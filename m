From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xbindkeys-config: add .editorconfig for generated file
Date: Wed, 07 May 2025 17:00:18 +0000
Message-ID: <404980.patch.f2a9d17b7a4e@nixpkgs.nixlore.dev>
In-Reply-To: <404980@nixpkgs.nixlore.dev>
References: <404980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404980/commits/f2a9d17b7a4e1941750d24b50ac6c08a10e3e3ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
