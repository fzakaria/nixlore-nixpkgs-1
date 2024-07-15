From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] python311Packages.outlines: mark as broken
Date: Mon, 15 Jul 2024 18:08:33 +0000
Message-ID: <327444.patch.37217cbd084c@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444/commits/37217cbd084cc927bd77d7bbec94f1e03c01e56b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/outlines/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index b7e51351f7ef..58e908e53a1c 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -57,5 +57,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/outlines-dev/outlines";
     license = licenses.asl20;
     maintainers = with maintainers; [ lach ];
+    # Missing dependencies since the last update
+    broken = true;
   };
 }
