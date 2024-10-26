From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: add prefix `extra-` to flake flags
Date: Sat, 26 Oct 2024 02:16:48 +0000
Message-ID: <351323.patch.608f85717f20@nixpkgs.nixlore.dev>
In-Reply-To: <351323@nixpkgs.nixlore.dev>
References: <351323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351323/commits/608f85717f201bbf217d876e3a27701cd1bf0b4e
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 6098aac7d378..b428406f95a2 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -41,7 +41,7 @@ while [ "$#" -gt 0 ]; do
             ;;
         --flake)
           flake="$1"
-          flakeFlags=(--experimental-features 'nix-command flakes')
+          flakeFlags=(--extra-experimental-features 'nix-command flakes')
           shift 1
           ;;
         --file|-f)
