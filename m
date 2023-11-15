From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] docs/hooks/qt-4: remove
Date: Wed, 15 Nov 2023 09:29:34 +0000
Message-ID: <267639.patch.2b08a064e110@nixpkgs.nixlore.dev>
In-Reply-To: <267639@nixpkgs.nixlore.dev>
References: <267639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267639/commits/2b08a064e11062e6ef3d995fe3c30c2ad671abd5
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was missed when qt4 was removed
---
 doc/hooks/index.md        | 1 -
 doc/hooks/qt-4.section.md | 3 ---
 2 files changed, 4 deletions(-)
 delete mode 100644 doc/hooks/qt-4.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 363d627e5258..1534ef85ccb9 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -25,7 +25,6 @@ perl.section.md
 pkg-config.section.md
 postgresql-test-hook.section.md
 python.section.md
-qt-4.section.md
 scons.section.md
 tetex-tex-live.section.md
 unzip.section.md
diff --git a/doc/hooks/qt-4.section.md b/doc/hooks/qt-4.section.md
deleted file mode 100644
index 4b704df49597..000000000000
--- a/doc/hooks/qt-4.section.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# Qt 4 {#qt-4}
-
-Sets the `QTDIR` environment variable to Qt’s path.
