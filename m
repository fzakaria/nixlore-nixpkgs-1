From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s3ql: remove dugong dependency
Date: Thu, 12 Dec 2024 21:58:36 +0000
Message-ID: <364731.patch.e18e2779343b@nixpkgs.nixlore.dev>
In-Reply-To: <364731@nixpkgs.nixlore.dev>
References: <364731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364731/commits/e18e2779343bc7f4ed7e7520cd6d50ed5b02da55
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the module has been vendored into it: https://github.com/s3ql/s3ql/commit/9819f85ec310b0345e7fe09f5a4805916d7ddeca
---
 pkgs/by-name/s3/s3ql/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/s3/s3ql/package.nix b/pkgs/by-name/s3/s3ql/package.nix
index 57f1a6aecfeb..8104a7c3c26e 100644
--- a/pkgs/by-name/s3/s3ql/package.nix
+++ b/pkgs/by-name/s3/s3ql/package.nix
@@ -27,7 +27,6 @@ python3.pkgs.buildPythonApplication rec {
     apsw
     cryptography
     defusedxml
-    dugong
     google-auth
     google-auth-oauthlib
     pyfuse3
