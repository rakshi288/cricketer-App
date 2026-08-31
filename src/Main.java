import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;

public class Main {

    static Scanner sc = new Scanner(System.in);

    public static void main(String[] args) {

        try {
            Connection con = DatabaseConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return;
            }

            System.out.println("Database connected successfully!");

            while (true) {

                System.out.println("\n========== CRICKETER APP ==========");
                System.out.println("1. View Players");
                System.out.println("2. Add Player");
                System.out.println("3. Search Player");
                System.out.println("4. Update Player");
                System.out.println("5. Delete Player");
                System.out.println("6. Exit");
                System.out.print("Enter your choice: ");

                int choice = sc.nextInt();
                sc.nextLine();

                switch (choice) {

                    case 1:
                        viewPlayers(con);
                        break;

                    case 2:
                        addPlayer(con);
                        break;

                    case 3:
                        searchPlayer(con);
                        break;

                    case 4:
                        updatePlayer(con);
                        break;

                    case 5:
                        deletePlayer(con);
                        break;

                    case 6:
                        System.out.println("Thank you for using Cricketer App!");
                        con.close();
                        return;

                    default:
                        System.out.println("Invalid choice.");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    static void viewPlayers(Connection con) {

        String sql = "SELECT player_id, player_name, country, role, team_id FROM player";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("\n========== PLAYER DETAILS ==========");

            while (rs.next()) {
                System.out.println(
                    rs.getInt("player_id") + " - " +
                    rs.getString("player_name") + " - " +
                    rs.getString("country") + " - " +
                    rs.getString("role") + " - Team ID: " +
                    rs.getInt("team_id")
                );
            }

        } catch (Exception e) {
            System.out.println("Error displaying players.");
            e.printStackTrace();
        }
    }

    static void addPlayer(Connection con) {

        System.out.print("Enter player name: ");
        String name = sc.nextLine();

        System.out.print("Enter date of birth (YYYY-MM-DD): ");
        String dob = sc.nextLine();

        System.out.print("Enter country: ");
        String country = sc.nextLine();

        System.out.print("Enter role: ");
        String role = sc.nextLine();

        System.out.print("Enter team ID: ");
        int teamId = sc.nextInt();
        sc.nextLine();

        String sql = "INSERT INTO player " +
                "(player_name, date_of_birth, country, role, team_id) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, dob);
            ps.setString(3, country);
            ps.setString(4, role);
            ps.setInt(5, teamId);

            ps.executeUpdate();

            System.out.println("Player added successfully!");

        } catch (Exception e) {
            System.out.println("Error adding player.");
            e.printStackTrace();
        }
    }

    static void searchPlayer(Connection con) {

        System.out.print("Enter player name to search: ");
        String name = sc.nextLine();

        String sql = "SELECT * FROM player WHERE player_name LIKE ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + name + "%");

            ResultSet rs = ps.executeQuery();

            boolean found = false;

            while (rs.next()) {

                found = true;

                System.out.println(
                    rs.getInt("player_id") + " - " +
                    rs.getString("player_name") + " - " +
                    rs.getString("country") + " - " +
                    rs.getString("role")
                );
            }

            if (!found) {
                System.out.println("Player not found.");
            }

        } catch (Exception e) {
            System.out.println("Error searching player.");
            e.printStackTrace();
        }
    }

    static void updatePlayer(Connection con) {

        System.out.print("Enter player ID: ");
        int id = sc.nextInt();
        sc.nextLine();

        System.out.print("Enter new player name: ");
        String name = sc.nextLine();

        String sql = "UPDATE player SET player_name = ? WHERE player_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("Player updated successfully!");
            } else {
                System.out.println("Player ID not found.");
            }

        } catch (Exception e) {
            System.out.println("Error updating player.");
            e.printStackTrace();
        }
    }

    static void deletePlayer(Connection con) {

        System.out.print("Enter player ID to delete: ");
        int id = sc.nextInt();
        sc.nextLine();

        String sql = "DELETE FROM player WHERE player_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("Player deleted successfully!");
            } else {
                System.out.println("Player ID not found.");
            }

        } catch (Exception e) {
            System.out.println("Error deleting player.");
            e.printStackTrace();
        }
    }
}