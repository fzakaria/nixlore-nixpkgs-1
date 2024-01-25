From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox_decrypt: add missing stdenv
Date: Thu, 25 Jan 2024 19:48:31 +0000
Message-ID: <283821.patch.5ffc55779d78@nixpkgs.nixlore.dev>
In-Reply-To: <283821@nixpkgs.nixlore.dev>
References: <283821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283821/commits/5ffc55779d78b281da3a8a5d98ce79d30c79b389
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/firefox_decrypt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
index 42531d428e3a..ce41f07569fb 100644
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ b/pkgs/tools/security/firefox_decrypt/default.nix
@@ -6,6 +6,7 @@
 , wheel
 , nss
 , nix-update-script
+, stdenv
 }:
 
 buildPythonApplication rec {
