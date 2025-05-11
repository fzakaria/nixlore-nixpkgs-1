From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svt-av1-psy: set `meta.mainProgram`
Date: Sun, 11 May 2025 22:27:34 +0000
Message-ID: <406281.patch.3e4f76c828bf@nixpkgs.nixlore.dev>
In-Reply-To: <406281@nixpkgs.nixlore.dev>
References: <406281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406281/commits/3e4f76c828bf81dff8a6f97b14f4215e85c54ab5
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 372aaad8adfc..25663c9bcfdc 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -74,5 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ johnrtitor ];
+    mainProgram = "SvtAv1EncApp";
   };
 })
