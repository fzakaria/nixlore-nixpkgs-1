From: "Philipp Herzog" <philipp.herzog@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add philtaken
Date: Wed, 29 Nov 2023 16:52:46 +0000
Message-ID: <270977.patch.22c74c6039da@nixpkgs.nixlore.dev>
In-Reply-To: <270977@nixpkgs.nixlore.dev>
References: <270977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270977/commits/22c74c6039da2a979888f874d89a0109fd6ea0ac
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 205541b186b1..ccad2860e33d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14164,6 +14164,15 @@
     githubId = 43863;
     name = "Philip Taron";
   };
+  philtaken = {
+    email = "philipp.herzog@protonmail.com";
+    github = "PhilTaken";
+    githubId = 13309623;
+    name = "Philipp Herzog";
+    keys = [{
+      fingerprint = "90F5 B605 DB46 D231 7AFD  EEC4 BDCD 0C4E 9F25 2898";
+    }];
+  };
   phip1611 = {
     email = "phip1611@gmail.com";
     github = "phip1611";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a738d33127da..e24e541f4832 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -299,6 +299,7 @@ with lib.maintainers; {
       theuni
       dpausp
       leona
+      philtaken
     ];
     scope = "Team for Flying Circus employees who collectively maintain packages.";
     shortName = "Flying Circus employees";
