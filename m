From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] octodns-providers.transip: 0.0.4 -> 1.0.0
Date: Mon, 05 May 2025 19:26:37 +0000
Message-ID: <404452.patch.26f140e3d44e@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/26f140e3d44e5b60e01e6fb1e6100b28ce1e9718
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-transip/compare/refs/tags/v0.0.4...refs/tags/v1.0.0

Changelog: https://github.com/octodns/octodns-transip/blob/v1.0.0/CHANGELOG.md
---
 pkgs/by-name/oc/octodns/providers/transip/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/transip/package.nix b/pkgs/by-name/oc/octodns/providers/transip/package.nix
index 6fdd6fa64732..1dd1add7c08f 100644
--- a/pkgs/by-name/oc/octodns/providers/transip/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/transip/package.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "octodns-transip";
-  version = "0.0.4";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-transip";
     tag = "v${version}";
-    hash = "sha256-Mq5UwhU7hPK3RgD3TWz6l8Qjtv7VN5TP+3b4ESN2jGs=";
+    hash = "sha256-mqrMzPnUSavSTiyjbLKQuwuwuE2Ghk94EXccpOpWLlM=";
   };
 
   build-system = [
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-transip";
     changelog = "https://github.com/octodns/octodns-transip/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = lib.teams.octodns.members ++ [ lib.maintainers.provokateurin ];
+    maintainers = [ lib.maintainers.provokateurin ];
+    teams = [ lib.teams.octodns ];
   };
 }
