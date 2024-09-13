From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/cernlib: document CERNLIB hook
Date: Fri, 13 Sep 2024 23:34:24 +0000
Message-ID: <341691.patch.513582c8592f@nixpkgs.nixlore.dev>
In-Reply-To: <341691@nixpkgs.nixlore.dev>
References: <341691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341691/commits/513582c8592ff4a78eb9549da841888a9cb64c50
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/cernlib.section.md | 3 +++
 doc/hooks/index.md           | 1 +
 2 files changed, 4 insertions(+)
 create mode 100644 doc/hooks/cernlib.section.md

diff --git a/doc/hooks/cernlib.section.md b/doc/hooks/cernlib.section.md
new file mode 100644
index 000000000000..e12b49e127ea
--- /dev/null
+++ b/doc/hooks/cernlib.section.md
@@ -0,0 +1,3 @@
+# CERNLIB {#cernlib-hook}
+
+This hook sets the `CERN`, `CERN_LEVEL`, and `CERN_ROOT` environment variables. They are part of [CERNLIB's build system](https://cernlib.web.cern.ch/install/install.html), and are are needed for some programs to compile correctly.
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 6d01c6cbcbe5..42a6553344b2 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -10,6 +10,7 @@ automake.section.md
 autopatchelf.section.md
 bmake.section.md
 breakpoint.section.md
+cernlib.section.md
 cmake.section.md
 gdk-pixbuf.section.md
 ghc.section.md
