From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cxxheaderparser: set platforms
Date: Mon, 30 Sep 2024 11:28:00 +0000
Message-ID: <345488.patch.4223e7177a6b@nixpkgs.nixlore.dev>
In-Reply-To: <345488@nixpkgs.nixlore.dev>
References: <345488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345488/commits/4223e7177a6b8b1e48e23b8cc9d10732827dc4da
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cxxheaderparser/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cxxheaderparser/default.nix b/pkgs/development/python-modules/cxxheaderparser/default.nix
index e423e8ebd5c1..2d6a079f1d60 100644
--- a/pkgs/development/python-modules/cxxheaderparser/default.nix
+++ b/pkgs/development/python-modules/cxxheaderparser/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/robotpy/cxxheaderparser";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix;
   };
 }
