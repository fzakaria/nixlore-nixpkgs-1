From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix eval
Date: Fri, 12 Jan 2024 14:24:04 +0000
Message-ID: <280511.patch.3ec5e5314b46@nixpkgs.nixlore.dev>
In-Reply-To: <280511@nixpkgs.nixlore.dev>
References: <280511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280511/commits/3ec5e5314b46950c10d173238d8d86a78d061d03
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 3a561646ad90..21d5e1470d8e 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -511,7 +511,7 @@ let
             perlPackages.ListCompare
             perlPackages.XMLLibXML
             # make-options-doc/default.nix
-            python3.withPackages (p: [ p.mistune ])
+            (python3.withPackages (p: [ p.mistune ]))
             shared-mime-info
             sudo
             texinfo
