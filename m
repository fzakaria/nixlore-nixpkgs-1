From: "JulianFP" <julian@partanengroup.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add JulianFP
Date: Mon, 07 Oct 2024 03:19:00 +0000
Message-ID: <347002.patch.dd94c734bf9f@nixpkgs.nixlore.dev>
In-Reply-To: <347002@nixpkgs.nixlore.dev>
References: <347002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347002/commits/dd94c734bf9f9312e3913ca6bccae21ddb99a721
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 60ab3903eb82..d3cc24d10cad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10682,6 +10682,12 @@
     githubId = 79042825;
     name = "Jan Kremer";
   };
+  JulianFP = {
+    name = "Julian Partanen";
+    github = "JulianFP";
+    githubId = 70963316;
+    keys = [ { fingerprint = "C61D 7747 43DE EF05 4E4A  3AC1 6FE2 79EB 5C9F 3466"; } ];
+  };
   juliendehos = {
     email = "dehos@lisic.univ-littoral.fr";
     github = "juliendehos";
