From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update package.nix
Date: Sat, 09 Nov 2024 07:44:13 +0000
Message-ID: <354700.patch.aa4ec758e260@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/aa4ec758e260c4576c735a5c6b38f134aeb1f94c
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlmsg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
index 24c72a125f23..3302432c85e3 100644
--- a/pkgs/by-name/dw/dwlmsg/package.nix
+++ b/pkgs/by-name/dw/dwlmsg/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitea,
   pkg-config,
   stdenv,
