From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-tips: 0-unstable-2024-11-14 -> 0-unstable-2024-12-26
Date: Wed, 01 Jan 2025 14:25:55 +0000
Message-ID: <369967.patch.f54954240dd3@nixpkgs.nixlore.dev>
In-Reply-To: <369967@nixpkgs.nixlore.dev>
References: <369967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369967/commits/f54954240dd3785fc8c57d6c33ffa978b48d2795
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli-tips/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index 3e8c9dbcaceb..f87fb4a9f1b5 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cli-tips";
-  version = "0-unstable-2024-11-14";
+  version = "0-unstable-2024-12-26";
 
   src = fetchFromGitHub {
     owner = "cli-stuff";
     repo = "cli-tips";
-    rev = "ebc191a54be7e39accd1948c3de8aded438d0495";
-    hash = "sha256-KELgatdL+2M5ktuAHEljIEJ9wqP578dp5tYWYPpP3bg=";
+    rev = "ddb654baa8ffda13e325e2d48f1089c64025153a";
+    hash = "sha256-eRQcYoqDxhsfbOdWGcYABQMcwjwmYQXfAUzTKeKPW8I=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
