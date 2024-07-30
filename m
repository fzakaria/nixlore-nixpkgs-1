From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cpplint: update to current HEAD (2.0-unreleased)
Date: Tue, 30 Jul 2024 14:02:20 +0000
Message-ID: <331088.patch.5c0db61c2d71@nixpkgs.nixlore.dev>
In-Reply-To: <331088@nixpkgs.nixlore.dev>
References: <331088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331088/commits/5c0db61c2d715bcae6968fe3c3633d680d4d6804
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/cpplint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/cpplint/default.nix b/pkgs/development/tools/analysis/cpplint/default.nix
index c71f2c684df7..0d2c48c87f28 100644
--- a/pkgs/development/tools/analysis/cpplint/default.nix
+++ b/pkgs/development/tools/analysis/cpplint/default.nix
@@ -6,15 +6,15 @@
 
 python3Packages.buildPythonApplication {
   pname = "cpplint";
-  version = "1.7-unreleased";
+  version = "2.0-unreleased";
   pyproject = true;
 
   # Fetch from github instead of pypi, since the test cases are not in the pypi archive
   src = fetchFromGitHub {
     owner = "cpplint";
     repo = "cpplint";
-    rev = "9be08b54bf2621eb8e52f813f33f5310af4b334e";
-    hash = "sha256-OnN0egGviM1zQqwG1KkbO6+QDnGdblyP7KstkUl1xZY=";
+    rev = "a3afd5c9a12a0ca46cc9d435b6aafdeb17d48e9a";
+    hash = "sha256-Uchx9H7yHLlj71BWcQ0DlT8FOpFQ/9dURVzwuZqyBqw=";
   };
 
   postPatch = ''
