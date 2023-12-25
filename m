From: "Ivan Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers: add ivandimitrov8080
Date: Mon, 25 Dec 2023 21:49:01 +0000
Message-ID: <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
In-Reply-To: <276788@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788/commits/5ea522dc0c2d8a3a49e644c776bb334bb56f55bf
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 9 +++++++++
 pkgs/by-name/sw/swhkd/package.nix | 1 +
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 59770def79fc..a4b1419b9eb9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8012,6 +8012,15 @@
       fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";
     }];
   };
+  ivandimitrov8080 = {
+    email = "ivan@idimitrov.dev";
+    github = "ivandimitrov8080";
+    githubId = 80976541;
+    name = "Ivan Kirilov Dimitrov";
+    keys = [{
+      fingerprint = "C565 2E79 2A7A 9110 DFA7  F77D 0BDA D4B2 11C4 9294";
+    }];
+  };
   ivankovnatsky = {
     github = "ivankovnatsky";
     githubId = 75213;
diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
index 3525b58e34bf..9c76affa12be 100644
--- a/pkgs/by-name/sw/swhkd/package.nix
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -24,5 +24,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/waycrate/swhkd/blob/main/CHANGELOG.md";
     license = lib.licenses.bsd2;
     mainProgram = "swhkd";
+    maintainers = with lib.maintainers; [ ivandimitrov8080 ];
   };
 }
