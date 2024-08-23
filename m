From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cron-descriptor: add changelog
Date: Fri, 23 Aug 2024 03:22:55 +0000
Message-ID: <336676.patch.7081728e6958@nixpkgs.nixlore.dev>
In-Reply-To: <336676@nixpkgs.nixlore.dev>
References: <336676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336676/commits/7081728e6958d1face38c357730ce0cb079d9c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cron-descriptor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
index 62461eaabb19..f15b250c6b53 100644
--- a/pkgs/development/python-modules/cron-descriptor/default.nix
+++ b/pkgs/development/python-modules/cron-descriptor/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library that converts cron expressions into human readable strings";
     homepage = "https://github.com/Salamek/cron-descriptor";
+    changelog = "https://github.com/Salamek/cron-descriptor/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ phaer ];
   };
