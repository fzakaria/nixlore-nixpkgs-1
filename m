From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] lora: use `tag` in fetchFromGitHub
Date: Mon, 10 Feb 2025 21:28:21 +0000
Message-ID: <380998.patch.41d706f5e228@nixpkgs.nixlore.dev>
In-Reply-To: <380998@nixpkgs.nixlore.dev>
References: <380998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380998/commits/41d706f5e2289c2465e9b4d4a3f4ef69ccfe1d88
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lora/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
index fa2389de0f91..63bd4b81fa05 100644
--- a/pkgs/by-name/lo/lora/package.nix
+++ b/pkgs/by-name/lo/lora/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "cyrealtype";
     repo = "lora";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-EHa8DUPFRvdYBdCY41gfjKGtTHwGIXCwD9Qc+Npmt1s=";
   };
 
