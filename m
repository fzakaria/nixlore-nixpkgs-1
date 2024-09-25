From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.semaphore-compat: fix license
Date: Wed, 25 Sep 2024 14:39:05 +0000
Message-ID: <344447.patch.f2a2417617ae@nixpkgs.nixlore.dev>
In-Reply-To: <344447@nixpkgs.nixlore.dev>
References: <344447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344447/commits/f2a2417617aee5597d168bbfb2f058e0a34dc145
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/semaphore-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/semaphore-compat/default.nix b/pkgs/development/ocaml-modules/semaphore-compat/default.nix
index 6b78fe81bce1..adbff78d5945 100644
--- a/pkgs/development/ocaml-modules/semaphore-compat/default.nix
+++ b/pkgs/development/ocaml-modules/semaphore-compat/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
   meta = with lib; {
     description = "Compatibility Semaphore module";
     homepage = "https://github.com/mirage/semaphore-compat";
-    license = licenses.lgpl21Only;
+    license = with licenses; [ lgpl21Plus ocamlLgplLinkingException ];
     maintainers = [ maintainers.sternenseemann ];
   };
 }
