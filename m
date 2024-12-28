From: "kleifgch" <81602214+kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewalld: fix typo
Date: Sat, 28 Dec 2024 18:03:57 +0000
Message-ID: <368878.patch.da051117bed5@nixpkgs.nixlore.dev>
In-Reply-To: <368878@nixpkgs.nixlore.dev>
References: <368878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368878/commits/da051117bed54241fdc1e9075cb0702d5dedf3c4
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 70fe4b26f600..0e10e14b03be 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     done
   '' + lib.optionalString withGui ''
     substituteInPlace src/firewall-applet.in \
-      --replace "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-conenction-editor"
+      --replace "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
   '';
 
   nativeBuildInputs = [
