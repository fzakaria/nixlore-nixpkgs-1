From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-dts2repl: 0-unstable-2026-12-01 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 19:41:29 +0000
Message-ID: <600979.patch.9dc40b3e9378@nixpkgs.nixlore.dev>
In-Reply-To: <600979@nixpkgs.nixlore.dev>
References: <600979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600979/commits/9dc40b3e937802f96321dad3ce865d26fc36d19c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/antmicro/dts2repl/compare/e0c6e26ef9251635405d61b1d878fb29f3acc0eb...65c610379a9c3b5dfdf11c1736da955299b4d907

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit c70efedb74e7a5af27de988f34afea4d275d252f)
---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index ef7b5bf0ce63..85b51bf71394 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "e0c6e26ef9251635405d61b1d878fb29f3acc0eb";
-    hash = "sha256-vtGCPIAEm+PE6QN7hv7CrGkaLk/2xpFEwt1kkHy/E1k=";
+    rev = "65c610379a9c3b5dfdf11c1736da955299b4d907";
+    hash = "sha256-kS3iET3uFLyrXekO1L5M1RCiFRdfW6cNoq8gu7dgz54=";
   };
 
   nativeBuildInputs = [
