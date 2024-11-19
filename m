From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/yabar: remove reference to nixos 18.03
Date: Tue, 19 Nov 2024 08:11:24 +0000
Message-ID: <357187.patch.569c78e8e0b7@nixpkgs.nixlore.dev>
In-Reply-To: <357187@nixpkgs.nixlore.dev>
References: <357187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357187/commits/569c78e8e0b7c20a64f71db6458846e0fa1b3ec9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to mention that anymore - it's just a fact by now.

(cherry picked from commit 7076d32d233e3d05195509f9ec61abed422f637b)
---
 nixos/modules/programs/yabar.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/yabar.nix b/nixos/modules/programs/yabar.nix
index ee8370b56914..e7168f85f41e 100644
--- a/nixos/modules/programs/yabar.nix
+++ b/nixos/modules/programs/yabar.nix
@@ -64,8 +64,8 @@ in
         description = ''
           The package which contains the `yabar` binary.
 
-          Nixpkgs provides the `yabar` and `yabar-unstable`
-          derivations since 18.03, so it's possible to choose.
+          Nixpkgs provides the `yabar` and `yabar-unstable`,
+          so it's possible to choose.
         '';
       };
 
