From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tz: 0.7.0 -> 0.8.0
Date: Fri, 14 Feb 2025 03:31:43 +0000
Message-ID: <381939.patch.c63192427180@nixpkgs.nixlore.dev>
In-Reply-To: <381939@nixpkgs.nixlore.dev>
References: <381939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381939/commits/c631924271809f4df9e1fb7115c820b3b6052f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tz/tz/package.nix b/pkgs/by-name/tz/tz/package.nix
index 7ddeb2d399e1..7c8caa485dd0 100644
--- a/pkgs/by-name/tz/tz/package.nix
+++ b/pkgs/by-name/tz/tz/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tz";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "oz";
     repo = "tz";
     rev = "v${version}";
-    sha256 = "sha256-Mnb0GdJ9dgaUanWBP5JOo6++6MfrUgncBRp4NIbhxf0=";
+    sha256 = "sha256-OpftKCEoAltvQw0bB3SyFeXUDiGjVHNDrrKsdRH6zl4=";
   };
 
-  vendorHash = "sha256-lcCra4LyebkmelvBs0Dd2mn6R64Q5MaUWc5AP8V9pec=";
+  vendorHash = "sha256-Mdp2bcqTawbeqdu06QfB4atLaPpPDoE/eisTytxCnj4=";
 
   meta = with lib; {
     description = "Time zone helper";
