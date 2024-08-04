From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] antora: declare meta.platforms
Date: Sun, 04 Aug 2024 22:01:29 +0000
Message-ID: <332341.patch.c7b93d24a77a@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/c7b93d24a77ae95d5f77b849936c7cf2f7cf063f
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antora/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index 3aec77b2e192..db7bfc78dfeb 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -34,5 +34,6 @@ buildNpmPackage rec {
     license = licenses.mpl20;
     mainProgram = "antora";
     maintainers = [ maintainers.ehllie ];
+    platforms = lib.platforms.all;
   };
 }
