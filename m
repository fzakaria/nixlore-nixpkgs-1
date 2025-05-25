From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] doc/rl-2505: re-introduce note about __structuredAttrs & python
Date: Sun, 25 May 2025 10:00:21 +0000
Message-ID: <410753.patch.fade580c6fb2@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/fade580c6fb2b520824ffeddadab0e84886fc5fd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this was accidentally removed in 8ae9309 instead of only being
moved from the highlight section

(cherry picked from commit 59b2dd24961f2e016aa497f837d89961fe907f3f)
---
 doc/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index c5392f690139..ae591ca87f1c 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -454,6 +454,8 @@
 
 - `gerbera` now has wavpack support.
 
+- `buildPythonPackage`, `buildPythonApplication` and the Python building setup hooks now support both `__structuredAttrs = true` and `__structuredAttrs = false`.
+
 - `buildGoModule` now supports a self-referencing `finalAttrs:` parameter
   containing the final arguments including overrides.
   This allows packaging configuration to be overridden in a consistent manner by
