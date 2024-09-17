From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/by-name: explain motivation for transition when custom args are used
Date: Tue, 17 Sep 2024 19:32:29 +0000
Message-ID: <342621.patch.3a0d86412351@nixpkgs.nixlore.dev>
In-Reply-To: <342621@nixpkgs.nixlore.dev>
References: <342621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342621/commits/3a0d86412351ad50a34dcef5cf2be21d8e1060f7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 61496fcfc48d..b337c8c78301 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -92,7 +92,7 @@ though this is not required and must not be expected.
 
 Note that definitions in `all-packages.nix` with custom arguments should not be removed.
 That is a backwards-incompatible change because it changes the `.override` interface.
-Such packages may still be moved to `pkgs/by-name` however, while keeping the definition in `all-packages.nix`.
+Such packages may still be moved to `pkgs/by-name` however, in order to avoid the slightly superficial choice of directory / category in which the `default.nix` file was placed, but please keep the definition in `all-packages.nix` using `callPackage`.
 See also [changing implicit attribute defaults](#changing-implicit-attribute-defaults).
 
 ## Limitations
