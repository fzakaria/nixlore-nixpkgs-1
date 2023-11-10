From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.mechanize: specify license
Date: Fri, 10 Nov 2023 07:37:44 +0000
Message-ID: <266614.patch.1863301fcbc7@nixpkgs.nixlore.dev>
In-Reply-To: <266614@nixpkgs.nixlore.dev>
References: <266614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266614/commits/1863301fcbc7a9708db91b9ea29476cf82167e1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mechanize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mechanize/default.nix b/pkgs/development/python-modules/mechanize/default.nix
index 8e5d147d303a..390f2955493b 100644
--- a/pkgs/development/python-modules/mechanize/default.nix
+++ b/pkgs/development/python-modules/mechanize/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     description = "Stateful programmatic web browsing in Python";
     homepage = "https://github.com/python-mechanize/mechanize";
     changelog = "https://github.com/python-mechanize/mechanize/blob/v${version}/ChangeLog";
-    license = "BSD-style";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ ];
   };
 }
