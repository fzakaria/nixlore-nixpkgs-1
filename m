From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stress: hardcode source repository
Date: Sat, 15 Feb 2025 20:30:24 +0000
Message-ID: <382409.patch.743e15e45f44@nixpkgs.nixlore.dev>
In-Reply-To: <382409@nixpkgs.nixlore.dev>
References: <382409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382409/commits/743e15e45f44172c3b7d5c79605d486798d8860b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stress/package.nix b/pkgs/by-name/st/stress/package.nix
index ff4f75e071fe..13aa17217819 100644
--- a/pkgs/by-name/st/stress/package.nix
+++ b/pkgs/by-name/st/stress/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "resurrecting-open-source-projects";
-    repo = finalAttrs.pname;
+    repo = "stress";
     rev = finalAttrs.version;
     hash = "sha256-1r0n/KE4RpO0txIViGxuc7G+I4Ds9AJYcuMx2/R97jg=";
   };
