From: "pedohorse" <13556996+pedohorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] maintainers: add pedohorse
Date: Thu, 04 Jul 2024 18:17:19 +0000
Message-ID: <324629.patch.39103842ab61@nixpkgs.nixlore.dev>
In-Reply-To: <324629@nixpkgs.nixlore.dev>
References: <324629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324629/commits/39103842ab619989116e07564f71dce7e7cc32b1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 5 +++++
 pkgs/applications/misc/houdini/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01211d6d7be8..1478567e99ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15500,6 +15500,11 @@
     githubId = 943430;
     name = "David Hagege";
   };
+  pedohorse = {
+    github = "pedohorse";
+    githubId = 13556996;
+    name = "pedohorse";
+  };
   pedrohlc = {
     email = "root@pedrohlc.com";
     github = "PedroHLC";
diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index 802d4fe3e675..4a0a24239a0b 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -108,6 +108,6 @@ buildFHSEnv rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "houdini";
     hydraPlatforms = [ ]; # requireFile src's should be excluded
-    maintainers = with lib.maintainers; [ canndrew kwohlfahrt ];
+    maintainers = with lib.maintainers; [ canndrew kwohlfahrt pedohorse ];
   };
 }
