From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] markdown-oxide: add HeitorAugustoLN as a maintainer
Date: Sat, 08 Mar 2025 00:47:52 +0000
Message-ID: <388100.patch.fcaec330392e@nixpkgs.nixlore.dev>
In-Reply-To: <388100@nixpkgs.nixlore.dev>
References: <388100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388100/commits/fcaec330392e6fe6872c6c5053fd456c493595ea
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdown-oxide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/markdown-oxide/package.nix b/pkgs/by-name/ma/markdown-oxide/package.nix
index 824c70f6a466..9bcb6a7cd31f 100644
--- a/pkgs/by-name/ma/markdown-oxide/package.nix
+++ b/pkgs/by-name/ma/markdown-oxide/package.nix
@@ -24,6 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       linsui
       jukremer
+      HeitorAugustoLN
     ];
     mainProgram = "markdown-oxide";
   };
