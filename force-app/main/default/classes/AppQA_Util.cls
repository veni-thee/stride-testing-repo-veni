// Stride QA test data (desktop app kit). Safe to delete after testing.
public with sharing class AppQA_Util {
    public static String welcome(String name) {
        return System.Label.AppQA_Welcome.replace('{0}', name == null ? '' : name);
    }
}