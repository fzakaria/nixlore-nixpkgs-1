From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xbindkeys-config: add .editorconfig for generated file
Date: Thu, 08 May 2025 07:10:40 +0000
Message-ID: <405145.patch.1d361b447e47@nixpkgs.nixlore.dev>
In-Reply-To: <405145@nixpkgs.nixlore.dev>
References: <405145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405145/commits/1d361b447e47341692478b15aadb77539314f73e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2a9d17b7a4e1941750d24b50ac6c08a10e3e3ef)
---
 pkgs/tools/X11/xbindkeys-config/.editorconfig | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 pkgs/tools/X11/xbindkeys-config/.editorconfig

diff --git a/pkgs/tools/X11/xbindkeys-config/.editorconfig b/pkgs/tools/X11/xbindkeys-config/.editorconfig
new file mode 100644
index 000000000000..40706d3ac28e
--- /dev/null
+++ b/pkgs/tools/X11/xbindkeys-config/.editorconfig
@@ -0,0 +1,2 @@
+[xbindkeys-config.1]
+trim_trailing_whitespace = unset
