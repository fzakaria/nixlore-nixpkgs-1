From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certdump: refactor maintainer
Date: Thu, 31 Oct 2024 20:17:49 +0000
Message-ID: <352705.patch.07a339052570@nixpkgs.nixlore.dev>
In-Reply-To: <352705@nixpkgs.nixlore.dev>
References: <352705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352705/commits/07a33905257082e35545329d9e6827246abd6c70
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certdump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
index ff712766f025..8ca524a684fe 100644
--- a/pkgs/by-name/ce/certdump/package.nix
+++ b/pkgs/by-name/ce/certdump/package.nix
@@ -34,6 +34,6 @@ buildDotnetModule rec {
       Cross-Platform tool to dump the signing certificate from a Portable Executable (PE) file.
     '';
     license = lib.licenses.asl20;
-    maintainers = builtins.attrValues { inherit (lib.maintainers) baloo; };
+    maintainers = [ lib.maintainers.baloo ];
   };
 }
