From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-wallpapers: 1.0.0-alpha.4 -> 1.0.0-alpha.5 (no-op)
Date: Sun, 12 Jan 2025 19:12:54 +0000
Message-ID: <373267.patch.715ec5464690@nixpkgs.nixlore.dev>
In-Reply-To: <373267@nixpkgs.nixlore.dev>
References: <373267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373267/commits/715ec5464690455c8fdc3ae8e12d8b212f30e0a5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index 26c64b5f5738..de370d6da187 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmic-wallpapers";
-  version = "1.0.0-alpha.4";
+  version = "1.0.0-alpha.5";
 
   src = fetchFromGitHub {
     owner = "pop-os";
