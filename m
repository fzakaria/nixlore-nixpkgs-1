From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pq-cli: 1.0.2-unstable-2024-07-15 -> 1.0.2-unstable-2025-04-04
Date: Mon, 07 Apr 2025 08:33:28 +0000
Message-ID: <396770.patch.b81c7469f6ee@nixpkgs.nixlore.dev>
In-Reply-To: <396770@nixpkgs.nixlore.dev>
References: <396770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396770/commits/b81c7469f6ee7773ab75a948ba467615cd25e75c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pq-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index d9e3ee1bc276..e28c93026d70 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pq-cli";
-  version = "1.0.2-unstable-2024-07-15";
+  version = "1.0.2-unstable-2025-04-04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "pq-cli";
-    rev = "4122e936c87436552f35ff7972d6e543ba6c837b";
-    hash = "sha256-PvHkTjPjOubhl9gfPTF7yNaFgg2GLk8y+PtF09fpaII=";
+    rev = "e6d18352c5874364a7bbb65ad41a198838d907ed";
+    hash = "sha256-gT9vxz4oAtoatG8dUDJbr60yyKhglFrxNe1SQMKilb8=";
   };
 
   build-system = with python3Packages; [
