From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfarranger: 1.11.0 -> 1.11.1
Date: Mon, 14 Oct 2024 07:30:45 +0000
Message-ID: <348470.patch.f60a5249b79f@nixpkgs.nixlore.dev>
In-Reply-To: <348470@nixpkgs.nixlore.dev>
References: <348470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348470/commits/f60a5249b79fc36656c5c5f40bdac7d6db8acf4b
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdfarranger/pdfarranger/compare/refs/tags/1.11.0...1.11.1

Changelog: https://github.com/pdfarranger/pdfarranger/releases/tag/1.11.1
---
 pkgs/by-name/pd/pdfarranger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index bcbad7a32dcb..8050e5af6755 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdfarranger";
-  version = "1.11.0";
+  version = "1.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdfarranger";
     repo = "pdfarranger";
     rev = "refs/tags/${version}";
-    hash = "sha256-bHV6EluA7xp+HyejnSWJwfRBDcTuZq5Gzz0KWIs0qhA=";
+    hash = "sha256-94qziqJaKW8/L/6+U1yojxdG8BmeAStn+qbfGemTrVA=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
