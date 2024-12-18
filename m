From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent: 3.87.1 -> 3.88.0
Date: Wed, 18 Dec 2024 19:57:38 +0000
Message-ID: <366291.patch.f9c5b631a9de@nixpkgs.nixlore.dev>
In-Reply-To: <366291@nixpkgs.nixlore.dev>
References: <366291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366291/commits/f9c5b631a9def785e9e4faeab5b9ecc5468447cf
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/buildkite/agent/compare/v3.87.1...v3.88.0
---
 pkgs/by-name/bu/buildkite-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index a846606d836e..91443e868c30 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -14,16 +14,16 @@
 }:
 buildGoModule rec {
   pname = "buildkite-agent";
-  version = "3.87.1";
+  version = "3.88.0";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "agent";
     rev = "v${version}";
-    hash = "sha256-L7ruto57E4uUEwo18krZgCQYl+9aJoIGgeecNEeVt54=";
+    hash = "sha256-iQo5uPNxrhEHQS3H7iKLBFTd2HGi01BNiKb/rlTBkRA=";
   };
 
-  vendorHash = "sha256-Snms9jzQ8+Tw+pJJth7AndskebF31bHKviJBA6Qu52I=";
+  vendorHash = "sha256-PA+eJj4fiw39xgNDJxSkH1oJMsu4RXtu4g8zMqgnkBM=";
 
   postPatch = ''
     substituteInPlace clicommand/agent_start.go --replace /bin/bash ${bash}/bin/bash
