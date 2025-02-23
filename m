From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] svt-av1: set `meta.mainProgram`
Date: Sun, 23 Feb 2025 00:16:54 +0000
Message-ID: <384375.patch.5116fbd378c1@nixpkgs.nixlore.dev>
In-Reply-To: <384375@nixpkgs.nixlore.dev>
References: <384375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384375/commits/5116fbd378c16a4500e14112915eaf732705c3e2
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 024539227d2e..b31b50bf46a3 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
     ];
     maintainers = with maintainers; [ Madouura ];
+    mainProgram = "SvtAv1EncApp";
     platforms = platforms.unix;
   };
 })
