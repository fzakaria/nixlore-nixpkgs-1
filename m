From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python311Packages.omemo-dr: specify license
Date: Fri, 10 Nov 2023 07:44:59 +0000
Message-ID: <266615.patch.0755b8eb842f@nixpkgs.nixlore.dev>
In-Reply-To: <266615@nixpkgs.nixlore.dev>
References: <266615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266615/commits/0755b8eb842ff9649d3367f7d8018c6210c7c414
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omemo-dr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
index 1b42692977e3..f2dcf73ddb37 100644
--- a/pkgs/development/python-modules/omemo-dr/default.nix
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     description = "OMEMO Double Ratchet";
     homepage = "https://dev.gajim.org/gajim/omemo-dr/";
     changelog = "https://dev.gajim.org/gajim/omemo-dr/-/blob/v${version}/CHANGELOG.md";
-    license = licenses.lgpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ ];
   };
 }
