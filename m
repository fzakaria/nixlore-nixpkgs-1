From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos-option: disable modernize-use-trailing-return-type
Date: Wed, 13 Nov 2024 20:35:36 +0000
Message-ID: <355748.patch.cf1171925878@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/cf117192587887bfc3a9a68504887814845bf07f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
index 4627a18c7161..ef187ed77fb5 100644
--- a/pkgs/tools/nix/nixos-option/.clang-tidy
+++ b/pkgs/tools/nix/nixos-option/.clang-tidy
@@ -4,6 +4,8 @@ Checks:
 - -bugprone-easily-swappable-parameters
 - performance-*
 - modernize-*
+# doesn't improve readability much in this project
+- -modernize-use-trailing-return-type
 - readability-*
 # don't find them too problematic
 - -readability-identifier-length
