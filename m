From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] nixos-option: add clang-tidy
Date: Wed, 13 Nov 2024 20:35:22 +0000
Message-ID: <355748.patch.00c3a3defe13@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/00c3a3defe134abf6c8d532ef5f99b9a960a14a2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/tools/nix/nixos-option/.clang-tidy

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
new file mode 100644
index 000000000000..a59bd8c73d7e
--- /dev/null
+++ b/pkgs/tools/nix/nixos-option/.clang-tidy
@@ -0,0 +1,21 @@
+Checks:
+# TODO
+#  - bugprone-*
+#  - performance-*
+#  - modernize-*
+#  - readability-*
+#  - misc-*
+#  - portability-*
+#  - concurrency-*
+#  - google-*
+#  - -google-readability-todo
+#
+#  # don't find them too problematic
+#  - -readability-identifier-length
+#  - -readability-magic-numbers
+#
+#  - cppcoreguidelines-*
+#  - -cppcoreguidelines-avoid-magic-numbers
+UseColor: true
+CheckOptions:
+  misc-non-private-member-variables-in-classes.IgnoreClassesWithAllMemberVariablesBeingPublic: True
