From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrapy: add vinnymeller as maintainer
Date: Sat, 27 Apr 2024 05:14:19 +0000
Message-ID: <307147.patch.d0850c519c5e@nixpkgs.nixlore.dev>
In-Reply-To: <307147@nixpkgs.nixlore.dev>
References: <307147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307147/commits/d0850c519c5e381a4de57200b6f7e233061ab9e9
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrapy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index db59f743e777..68bb9460c14f 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -151,6 +151,6 @@ buildPythonPackage rec {
     homepage = "https://scrapy.org/";
     changelog = "https://github.com/scrapy/scrapy/raw/${version}/docs/news.rst";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ vinnymeller ];
   };
 }
