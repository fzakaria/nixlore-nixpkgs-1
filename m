From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pq-cli: 1.0.2-unstable-2025-04-04 -> 1.0.2-unstable-2025-04-10
Date: Wed, 16 Apr 2025 17:07:10 +0000
Message-ID: <399263.patch.893e5d504c0a@nixpkgs.nixlore.dev>
In-Reply-To: <399263@nixpkgs.nixlore.dev>
References: <399263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399263/commits/893e5d504c0a82bb24fd7a4003e73cc9cdfde2a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pq-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index e28c93026d70..225ee762b0d7 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pq-cli";
-  version = "1.0.2-unstable-2025-04-04";
+  version = "1.0.2-unstable-2025-04-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "pq-cli";
-    rev = "e6d18352c5874364a7bbb65ad41a198838d907ed";
-    hash = "sha256-gT9vxz4oAtoatG8dUDJbr60yyKhglFrxNe1SQMKilb8=";
+    rev = "7790e52a6d3c0f6fbaf45f581f0fb98f78247af6";
+    hash = "sha256-lRvjSOhEAur8dhrtpGb89BMD3o6/E1aJjyp+G4xZDnQ=";
   };
 
   build-system = with python3Packages; [
