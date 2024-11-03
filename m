From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-mitm: add missing `pynacl` dependency
Date: Sun, 03 Nov 2024 09:38:57 +0000
Message-ID: <353306.patch.5804eec404be@nixpkgs.nixlore.dev>
In-Reply-To: <353306@nixpkgs.nixlore.dev>
References: <353306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353306/commits/5804eec404be3ce8a55aff146c2c2eb7d89a725e
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ssh-mitm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
index 7020bcf32d9a..0ea0335fe0cf 100644
--- a/pkgs/tools/security/ssh-mitm/default.nix
+++ b/pkgs/tools/security/ssh-mitm/default.nix
@@ -53,6 +53,7 @@ buildPythonApplication rec {
   propagatedBuildInputs = [
     argcomplete
     colored
+    pynacl
     packaging
     paramiko
     pytz
