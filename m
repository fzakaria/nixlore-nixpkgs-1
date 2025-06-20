From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pre2k: relax ldap3
Date: Fri, 20 Jun 2025 20:04:34 +0000
Message-ID: <418520.patch.6a2fd1d4df7c@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520/commits/6a2fd1d4df7c5c90ccb636bff8ac4ab1e7ce75fb
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre2k/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pre2k/package.nix b/pkgs/by-name/pr/pre2k/package.nix
index da83ea80b9f6..46a5d3fc9de1 100644
--- a/pkgs/by-name/pr/pre2k/package.nix
+++ b/pkgs/by-name/pr/pre2k/package.nix
@@ -18,6 +18,7 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "impacket"
+    "ldap3"
     "pyasn1"
     "rich"
     "typer"
