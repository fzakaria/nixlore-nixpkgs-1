From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyeapi: update changelog URL
Date: Tue, 20 Aug 2024 04:03:18 +0000
Message-ID: <335982.patch.e64ca20dd9a9@nixpkgs.nixlore.dev>
In-Reply-To: <335982@nixpkgs.nixlore.dev>
References: <335982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335982/commits/e64ca20dd9a9a369dfa86e4ce045d2f6c870c943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyeapi/default.nix b/pkgs/development/python-modules/pyeapi/default.nix
index 97b46eb63c33..190ea1c9beae 100644
--- a/pkgs/development/python-modules/pyeapi/default.nix
+++ b/pkgs/development/python-modules/pyeapi/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Client for Arista eAPI";
     homepage = "https://github.com/arista-eosplus/pyeapi";
-    changelog = "https://github.com/arista-eosplus/pyeapi/releases/tag/v${version}";
+    changelog = "https://github.com/arista-eosplus/pyeapi/releases/tag/v.${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ astro ];
   };
