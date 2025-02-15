From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stress: replace `rev` with `tag` in `fetchFromGitHub`
Date: Sat, 15 Feb 2025 20:30:25 +0000
Message-ID: <382409.patch.4bd83c8f3fe7@nixpkgs.nixlore.dev>
In-Reply-To: <382409@nixpkgs.nixlore.dev>
References: <382409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382409/commits/4bd83c8f3fe70a5e3fd837ef4cf04a3079914e44
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stress/package.nix b/pkgs/by-name/st/stress/package.nix
index 13aa17217819..a61ba45c7b12 100644
--- a/pkgs/by-name/st/stress/package.nix
+++ b/pkgs/by-name/st/stress/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "resurrecting-open-source-projects";
     repo = "stress";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-1r0n/KE4RpO0txIViGxuc7G+I4Ds9AJYcuMx2/R97jg=";
   };
 
