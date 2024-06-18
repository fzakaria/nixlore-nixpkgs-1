From: "James (Jamalam)" <james@jamalam.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jamalam
Date: Tue, 18 Jun 2024 17:15:27 +0000
Message-ID: <320832.patch.55d48b15ca0b@nixpkgs.nixlore.dev>
In-Reply-To: <320832@nixpkgs.nixlore.dev>
References: <320832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320832/commits/55d48b15ca0b546e39ac646b8f25db4b972d04a7
X-GitHub-Login: Jamalam360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8835e8c91403..5664015cf7fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8891,6 +8891,13 @@
     github = "jali-clarke";
     githubId = 17733984;
   };
+  jamalam = {
+    email = "james@jamalam.tech";
+    name = "jamalam";
+    github = "Jamalam360";
+    githubId = 56727311;
+    keys = [ { fingerprint = "B1B2 2BA0 FC39 D4B4 2240  5F55 D86C D68E 8DB2 E368"; } ];
+  };
   james-atkins = {
     name = "James Atkins";
     github = "james-atkins";
