From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.boto: mark as broken
Date: Mon, 16 Sep 2024 20:52:35 +0000
Message-ID: <342395.patch.3e202cdc67ab@nixpkgs.nixlore.dev>
In-Reply-To: <342395@nixpkgs.nixlore.dev>
References: <342395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342395/commits/3e202cdc67aba0eca1e4cd772a65424314e07b12
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained since 2020, archived in the beginning of May 2024 and boken
https://github.com/boto/boto/issues/3951
---
 pkgs/development/python-modules/boto/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 0d352c9e2c52..3549c6986cf1 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -59,5 +59,8 @@ buildPythonPackage rec {
       Services.  This includes S3, SQS, EC2, among others.
     '';
     maintainers = [ ];
+    # Unmaintained since 2020, archived in the beginning of May 2024 and broken
+    # https://github.com/boto/boto/issues/3951
+    broken = true;
   };
 }
