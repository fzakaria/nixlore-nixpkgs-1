From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add maintainer
Date: Sat, 22 Jun 2024 12:12:22 +0000
Message-ID: <321747.patch.93e88d3b5bfb@nixpkgs.nixlore.dev>
In-Reply-To: <321747@nixpkgs.nixlore.dev>
References: <321747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321747/commits/93e88d3b5bfb2df51bfa0b9b02859ba563cf3ef6
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/by-name/ea/ear2ctl/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ec5d9e6b7552..95673c211f41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14003,6 +14003,11 @@
     githubId = 1386642;
     name = "Noah Brenowitz";
   };
+  jaredmontoya = {
+    name = "Jared Montoya";
+    github = "jaredmontoya";
+    githubId = 49511278;
+  };
   nbsp = {
     email = "aoife@enby.space";
     matrix = "@nbsp:enby.space";
diff --git a/pkgs/by-name/ea/ear2ctl/package.nix b/pkgs/by-name/ea/ear2ctl/package.nix
index ebb255b37cdb..4d4e038f85f0 100644
--- a/pkgs/by-name/ea/ear2ctl/package.nix
+++ b/pkgs/by-name/ea/ear2ctl/package.nix
@@ -20,6 +20,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Linux controller for the Nothing Ear (2)";
     homepage = "https://gitlab.com/bharadwaj-raju/ear2ctl";
+    maintainers = with lib.maintainers; [ jaredmontoya ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "ear2ctl";
