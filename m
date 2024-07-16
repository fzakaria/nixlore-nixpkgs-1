From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.sunrise-commander: trivialBuild -> melpaBuild
Date: Tue, 16 Jul 2024 12:29:41 +0000
Message-ID: <327634.patch.4a6cd36d2d9d@nixpkgs.nixlore.dev>
In-Reply-To: <327634@nixpkgs.nixlore.dev>
References: <327634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327634/commits/4a6cd36d2d9d9c07d8de78e8f090ba246385b1b8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/278925
---
 .../manual-packages/sunrise-commander/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index 9ec2a4bfdc9e..e77b0f9c8ea4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -1,10 +1,11 @@
 { lib
-, trivialBuild
+, melpaBuild
 , fetchFromGitHub
 }:
 
-trivialBuild {
+melpaBuild {
   pname = "sunrise-commander";
+  ename = "sunrise";
   version = "0-unstable-2021-09-27";
 
   src = fetchFromGitHub {
