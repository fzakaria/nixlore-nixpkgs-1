From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python311Packages.mechanize: add changelog to meta
Date: Fri, 10 Nov 2023 07:37:43 +0000
Message-ID: <266614.patch.1fcdc3f05a6e@nixpkgs.nixlore.dev>
In-Reply-To: <266614@nixpkgs.nixlore.dev>
References: <266614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266614/commits/1fcdc3f05a6e030c602c7c1549a3b19767d21d04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mechanize/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mechanize/default.nix b/pkgs/development/python-modules/mechanize/default.nix
index 8896aa4b515d..8e5d147d303a 100644
--- a/pkgs/development/python-modules/mechanize/default.nix
+++ b/pkgs/development/python-modules/mechanize/default.nix
@@ -20,7 +20,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Stateful programmatic web browsing in Python";
     homepage = "https://github.com/python-mechanize/mechanize";
+    changelog = "https://github.com/python-mechanize/mechanize/blob/v${version}/ChangeLog";
     license = "BSD-style";
+    maintainers = with maintainers; [ ];
   };
-
 }
