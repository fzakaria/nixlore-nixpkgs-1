From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] nixos-option: enable more lints
Date: Wed, 13 Nov 2024 20:35:32 +0000
Message-ID: <355748.patch.1e59fb41f0a6@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/1e59fb41f0a669621979161ea4857c9d32e979d9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
index 71c13839afe5..8468b33e2b80 100644
--- a/pkgs/tools/nix/nixos-option/.clang-tidy
+++ b/pkgs/tools/nix/nixos-option/.clang-tidy
@@ -10,14 +10,12 @@ Checks:
 # don't find them too problematic
 - -readability-identifier-length
 - -readability-magic-numbers
+- portability-*
+- concurrency-*
+- google-*
+- -google-readability-todo
 # TODO
 #  - misc-*
-#  - portability-*
-#  - concurrency-*
-#  - google-*
-#  - -google-readability-todo
-#
-#
 #  - cppcoreguidelines-*
 #  - -cppcoreguidelines-avoid-magic-numbers
 UseColor: true
