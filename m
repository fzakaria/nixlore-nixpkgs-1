From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] starship: add sigmasquadron to meta.maintainers
Date: Sun, 27 Apr 2025 19:26:13 +0000
Message-ID: <402347.patch.7ae29af33b2c@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/7ae29af33b2c56f21ce39c675137c0fd85a9662d
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module inherits the package's maintainers as the module maintainers.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit d44794cfbf7d8f62937b0f63a5484f57a081be64)
---
 pkgs/by-name/st/starship/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index efbc1d3e1b14..75f3eba7eb9f 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -75,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       danth
       Br1ght0ne
       Frostman
+      sigmasquadron
     ];
     mainProgram = "starship";
   };
