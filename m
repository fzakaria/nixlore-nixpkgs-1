From: "Chris Dombroski" <cdombroski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-ui: 9.32.0 -> 10.1.4
Date: Wed, 02 Apr 2025 13:31:29 +0000
Message-ID: <395488.patch.a73e528f7385@nixpkgs.nixlore.dev>
In-Reply-To: <395488@nixpkgs.nixlore.dev>
References: <395488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395488/commits/a73e528f73853e8735972a809f6d3da79e940e55
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zwave-js/zwave-js-ui/compare/refs/tags/v9.32.0...v10.1.4

Changelog: https://github.com/zwave-js/zwave-js-ui/blob/v10.1.4/CHANGELOG.md
---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index d8dd3c074eb1..75e46d5e9de9 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "9.32.0";
+  version = "10.1.4";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-DZm3IoLc28YMbwWL6+qHd5BSyRQswRatEvGmwuIzBZM=";
+    hash = "sha256-J0H+iZh7+Y4SXszcTWZJAfqH5KdTbfjDcwIVafQNjF8=";
   };
-  npmDepsHash = "sha256-FZ/iStpC5DiNthV42/QAzek261ZUAL1DOEIixVlArZ0=";
+  npmDepsHash = "sha256-RfTBbg3f93+qBZpy6a73lQhDshb/gcHQ9mJqFdHX8Ww=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
