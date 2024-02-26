From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/X11/xdg-utils/default.nix
Date: Mon, 26 Feb 2024 22:56:16 +0000
Message-ID: <291692.patch.d2982ac5290a@nixpkgs.nixlore.dev>
In-Reply-To: <291692@nixpkgs.nixlore.dev>
References: <291692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291692/commits/d2982ac5290aab0b256d15d612c7aed54d0d059a
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 2163c0660e18..b9c286328a49 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -124,7 +124,6 @@ let
         export PERL5LIB=${with perlPackages; makePerlPath [ FileMimeInfo ]}
         export PATH=$PATH:${lib.makeBinPath [ coreutils perlPackages.FileMimeInfo ]}
       ''}";
-
     }
 
     {
