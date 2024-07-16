From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.sunrise-commander: format using nixfmt-rfc-style
Date: Tue, 16 Jul 2024 12:29:42 +0000
Message-ID: <327634.patch.7a5f780e5e20@nixpkgs.nixlore.dev>
In-Reply-To: <327634@nixpkgs.nixlore.dev>
References: <327634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327634/commits/7a5f780e5e207499790d6c5b76e88672d12f2cec
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/sunrise-commander/default.nix          | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index e77b0f9c8ea4..23fa618283b0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, melpaBuild
-, fetchFromGitHub
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
 }:
 
 melpaBuild {
