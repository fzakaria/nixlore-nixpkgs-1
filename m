From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] xfce.xfmpc: 0.3.1-2024-05-29 -> 0.3.2
Date: Sat, 28 Dec 2024 09:53:17 +0000
Message-ID: <368767.patch.78e9387d2420@nixpkgs.nixlore.dev>
In-Reply-To: <368767@nixpkgs.nixlore.dev>
References: <368767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368767/commits/78e9387d2420e7354a3ba84002ebdb3b73110869
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfmpc/-/compare/cf40dffec6e9b80abb1f1aa6d7dceef4790173dc...xfmpc-0.3.2
---
 pkgs/desktops/xfce/applications/xfmpc/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
index 85088a61937e..03f7acb3e663 100644
--- a/pkgs/desktops/xfce/applications/xfmpc/default.nix
+++ b/pkgs/desktops/xfce/applications/xfmpc/default.nix
@@ -12,10 +12,8 @@
 mkXfceDerivation rec {
   category = "apps";
   pname = "xfmpc";
-  # Last release is too old
-  version = "0.3.1-2024-05-29";
-  rev = "cf40dffec6e9b80abb1f1aa6d7dceef4790173dc";
-  sha256 = "sha256-moCWSLGBJuWM4/lRJi6D3w38iJeCntLo3Vl/eVfu7lw=";
+  version = "0.3.2";
+  sha256 = "sha256-V5YHvhcWv6IUPe8W1VtuPagj3uU3s+ikgu3ZnRF48O4=";
 
   nativeBuildInputs = [
     vala
@@ -33,7 +31,7 @@ mkXfceDerivation rec {
   meta = with lib; {
     description = "MPD client written in GTK";
     homepage = "https://docs.xfce.org/apps/xfmpc/start";
-    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/${rev}/NEWS";
+    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${version}/NEWS";
     maintainers = with maintainers; [ doronbehar ] ++ teams.xfce.members;
     mainProgram = "xfmpc";
   };
