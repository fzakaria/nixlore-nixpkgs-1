From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildkite-agent: 3.76.1 -> 3.76.2
Date: Fri, 23 Aug 2024 11:41:51 +0000
Message-ID: <336755.patch.5db2327502d2@nixpkgs.nixlore.dev>
In-Reply-To: <336755@nixpkgs.nixlore.dev>
References: <336755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336755/commits/5db2327502d220e815be6ca48099266684160d31
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e3a3790f4d265f99e656520422043a9fd3efd02)
---
 pkgs/by-name/bu/buildkite-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index 44c6099fc40b..128813f7bea3 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -13,13 +13,13 @@
 }:
 buildGoModule rec {
   pname = "buildkite-agent";
-  version = "3.76.1";
+  version = "3.76.2";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "agent";
     rev = "v${version}";
-    sha256 = "sha256-0i2b7sVBkV5zcJo+K5kg2Ojbix0rlQRXHKAmL9PJs+g=";
+    sha256 = "sha256-XAMrc8HEdCGeI0l6u4n81xhiGkI39b7Poly5CP/b0R8=";
   };
 
   vendorHash = "sha256-0P6EXqQa6WxhjNJ4X6THvjJRK/UQvqXTv+7IJViFAQs=";
