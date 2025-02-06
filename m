From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-tips: 0-unstable-2024-12-26 -> 0-unstable-2025-02-03
Date: Thu, 06 Feb 2025 13:35:21 +0000
Message-ID: <379836.patch.2ef4cb56c592@nixpkgs.nixlore.dev>
In-Reply-To: <379836@nixpkgs.nixlore.dev>
References: <379836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379836/commits/2ef4cb56c5925028e1130d7905fe4b72a1c06eb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli-tips/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index f87fb4a9f1b5..5283dd416d6f 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cli-tips";
-  version = "0-unstable-2024-12-26";
+  version = "0-unstable-2025-02-03";
 
   src = fetchFromGitHub {
     owner = "cli-stuff";
     repo = "cli-tips";
-    rev = "ddb654baa8ffda13e325e2d48f1089c64025153a";
-    hash = "sha256-eRQcYoqDxhsfbOdWGcYABQMcwjwmYQXfAUzTKeKPW8I=";
+    rev = "34e37224b51362003d1c5af2b0b6bc2a02b668d9";
+    hash = "sha256-ZJQGa7gaR76zsdZOVoIf87h2wraFFOuonJEDy6J8ygQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
