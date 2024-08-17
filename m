From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Remove `lib.mdDoc`
Date: Sat, 17 Aug 2024 17:48:47 +0000
Message-ID: <335430.patch.11b87a0e9f40@nixpkgs.nixlore.dev>
In-Reply-To: <335430@nixpkgs.nixlore.dev>
References: <335430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335430/commits/11b87a0e9f403b2345261330a78e7c1c581dba99
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't remember why I originally included it
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index ae971e001ee7..a6160e8c2349 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -36,7 +36,7 @@ let
         imageStream = mkOption {
           type = with types; nullOr package;
           default = null;
-          description = lib.mdDoc ''
+          description = ''
             Path to a script that streams the desired image on standard output.
 
             This option is mainly intended for use with
