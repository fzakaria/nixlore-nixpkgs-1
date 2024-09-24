From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitea-actions-runner: nixfmt
Date: Tue, 24 Sep 2024 19:49:50 +0000
Message-ID: <344285.patch.d4c0e9acf8e7@nixpkgs.nixlore.dev>
In-Reply-To: <344285@nixpkgs.nixlore.dev>
References: <344285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344285/commits/d4c0e9acf8e7dc2064d0e6d6b982bc1371e53024
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 10e07234aafa..8c08e3b3a591 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, fetchFromGitea
-, buildGoModule
-, testers
-, gitea-actions-runner
+{
+  lib,
+  fetchFromGitea,
+  buildGoModule,
+  testers,
+  gitea-actions-runner,
 }:
 
 buildGoModule rec {
