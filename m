From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zircolite: 2.9.9 -> 2.10.0
Date: Mon, 15 Jan 2024 12:18:29 +0000
Message-ID: <281126.patch.8db1e24adb0e@nixpkgs.nixlore.dev>
In-Reply-To: <281126@nixpkgs.nixlore.dev>
References: <281126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281126/commits/8db1e24adb0e75260b0e2a5f32c1a86a56dc728b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wagga40/Zircolite/compare/refs/tags/2.9.9...2.10.0

Changelog: https://github.com/wagga40/Zircolite/releases/tag/2.10.0
---
 pkgs/by-name/zi/zircolite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zircolite/package.nix b/pkgs/by-name/zi/zircolite/package.nix
index 0c430916c987..799f2002963c 100644
--- a/pkgs/by-name/zi/zircolite/package.nix
+++ b/pkgs/by-name/zi/zircolite/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zircolite";
-  version = "2.9.9";
+  version = "2.10.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "wagga40";
     repo = "Zircolite";
     rev = "refs/tags/${version}";
-    hash = "sha256-De1FLeYZY9eiBW18AVAMtYysC0b8AzO5HtFKxyzK9GY=";
+    hash = "sha256-r5MIoP+6CnAGsOtK4YLshLBVSZN2NVrwnkuHHDdLZrQ=";
   };
 
   __darwinAllowLocalNetworking = true;
