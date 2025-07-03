From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! add pyftpdlib
Date: Thu, 03 Jul 2025 15:38:30 +0000
Message-ID: <422127.patch.aef5efa3a975@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/aef5efa3a97547ab058bd4cfcd4d512723754d25
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 0c191c80161c..097ac3b2f648 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -123,6 +123,7 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; ([
     jinja2
+    pyftpdlib
   ] ++ (optionalsEd "im" [
     argon2-cffi
     mutagen
