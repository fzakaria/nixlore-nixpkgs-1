From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minisign: 2.0.0 -> 2.0.1
Date: Sat, 12 Dec 2026 06:12:03 +0000
Message-ID: <601177.patch.91735e1afea0@nixpkgs.nixlore.dev>
In-Reply-To: <601177@nixpkgs.nixlore.dev>
References: <601177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601177/commits/91735e1afea05dfb8ba801b63138c4a4bb1aa805
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minisign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minisign/package.nix b/pkgs/by-name/mi/minisign/package.nix
index 14dd0fc9cbf6..f06ea0733d63 100644
--- a/pkgs/by-name/mi/minisign/package.nix
+++ b/pkgs/by-name/mi/minisign/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minisign";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     repo = "minisign";
     owner = "jedisct1";
     tag = finalAttrs.version;
-    hash = "sha256-+prpTA2S62NZZiLhy2q48uV99Lr1i/Q1Gl0Yz+urwG0=";
+    hash = "sha256-0QenZ45LXv8Y1Bct9tTgAblsFHpohS8855Y7Ose45lU=";
   };
 
   nativeBuildInputs = [
