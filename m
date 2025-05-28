From: "Mason Mackaman" <masondeanm@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add meta.mainProgram to crane/go-containerregistry
Date: Wed, 28 May 2025 17:16:07 +0000
Message-ID: <411807.patch.694246f27585@nixpkgs.nixlore.dev>
In-Reply-To: <411807@nixpkgs.nixlore.dev>
References: <411807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411807/commits/694246f27585877eff8bb568ab6310c781d4b3a9
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so `lib.getExe pkgs.crane` works
---
 pkgs/by-name/go/go-containerregistry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-containerregistry/package.nix b/pkgs/by-name/go/go-containerregistry/package.nix
index bd307c577a14..2e8bf5d90543 100644
--- a/pkgs/by-name/go/go-containerregistry/package.nix
+++ b/pkgs/by-name/go/go-containerregistry/package.nix
@@ -68,6 +68,7 @@ buildGoModule rec {
     description = "Tools for interacting with remote images and registries including crane and gcrane";
     homepage = "https://github.com/google/go-containerregistry";
     license = licenses.asl20;
+    mainProgram = "crane";
     maintainers = with maintainers; [ yurrriq ];
   };
 }
