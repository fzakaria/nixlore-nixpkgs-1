From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freeipa: add missing ifaddr dependency
Date: Tue, 11 Feb 2025 17:53:25 +0000
Message-ID: <381235.patch.c933532ad6b5@nixpkgs.nixlore.dev>
In-Reply-To: <381235@nixpkgs.nixlore.dev>
References: <381235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381235/commits/c933532ad6b53a79e60738b8faf9aa5ceecf8e85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make the ipa-client-automount script work

(cherry picked from commit cd2166e93083693c3a588b52c538c63466a9892f)
---
 pkgs/os-specific/linux/freeipa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
index 212080d23365..3a7edb9abbb9 100644
--- a/pkgs/os-specific/linux/freeipa/default.nix
+++ b/pkgs/os-specific/linux/freeipa/default.nix
@@ -64,6 +64,7 @@ let
     jinja2
     augeas
     samba
+    ifaddr
   ];
 in
 stdenv.mkDerivation rec {
