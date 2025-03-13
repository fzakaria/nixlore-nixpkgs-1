From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fish: add myself as maintainer
Date: Thu, 13 Mar 2025 11:40:38 +0000
Message-ID: <389486.patch.b47e684d458a@nixpkgs.nixlore.dev>
In-Reply-To: <389486@nixpkgs.nixlore.dev>
References: <389486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389486/commits/b47e684d458a5838e6346fee088f4cb0611e487e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 778410e8e294..96386d8c2a0b 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -386,6 +386,7 @@ stdenv.mkDerivation (finalAttrs: {
       cole-h
       winter
       sigmasquadron
+      rvdp
     ];
     mainProgram = "fish";
   };
