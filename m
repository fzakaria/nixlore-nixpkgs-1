From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devmode: copy symlinks when syncing
Date: Mon, 05 May 2025 15:32:41 +0000
Message-ID: <404401.patch.1c680a700eaa@nixpkgs.nixlore.dev>
In-Reply-To: <404401@nixpkgs.nixlore.dev>
References: <404401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404401/commits/1c680a700eaa22756250d7826f453ad6cb37cdf2
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index c3cf994df65e..011127b26ea1 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -55,6 +55,7 @@ let
         --chmod=u=rwX \
         --delete-before \
         --delay-updates \
+        --links \
         $out_link/ \
         $serve/
     else
