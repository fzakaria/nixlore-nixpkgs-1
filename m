From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt-lint: fix nativeCheckInputs attribute
Date: Fri, 11 Dec 2026 22:57:05 +0000
Message-ID: <601073.patch.a72577f57e1e@nixpkgs.nixlore.dev>
In-Reply-To: <601073@nixpkgs.nixlore.dev>
References: <601073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601073/commits/a72577f57e1e27e1afb078c893ffcfcfa93a6207
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/salt-lint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/salt-lint/package.nix b/pkgs/by-name/sa/salt-lint/package.nix
index 617d352ccc81..7c3be3be66b7 100644
--- a/pkgs/by-name/sa/salt-lint/package.nix
+++ b/pkgs/by-name/sa/salt-lint/package.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
   ];
 
-  nativeInputChecks = [
+  nativeCheckInputs = [
     python3Packages.pytestCheckHook
     versionCheckHook
   ];
