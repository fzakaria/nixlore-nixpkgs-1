From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] starship: add sigmasquadron to meta.maintainers
Date: Mon, 21 Apr 2025 01:08:49 +0000
Message-ID: <400431.patch.d44794cfbf7d@nixpkgs.nixlore.dev>
In-Reply-To: <400431@nixpkgs.nixlore.dev>
References: <400431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400431/commits/d44794cfbf7d8f62937b0f63a5484f57a081be64
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module inherits the package's maintainers as the module maintainers.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/st/starship/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 22feec90455b..76e7fdc124ec 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Br1ght0ne
       Frostman
       awwpotato
+      sigmasquadron
     ];
     mainProgram = "starship";
   };
