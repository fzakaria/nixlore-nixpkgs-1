From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/hooks/xfce4-dev-tools: document hook
Date: Sat, 26 Oct 2024 19:23:04 +0000
Message-ID: <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
In-Reply-To: <351512@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512/commits/1eeac533297e8774a97f507efebc251e0b79dc80
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #341479

Related: https://github.com/orgs/NixOS/projects/67/views/1?pane=issue&itemId=84912848
---
 doc/hooks/index.md                   | 1 +
 doc/hooks/xfce4-dev-tools.section.md | 5 +++++
 2 files changed, 6 insertions(+)
 create mode 100644 doc/hooks/xfce4-dev-tools.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index aaa447373516..f4e05c2262ca 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -39,4 +39,5 @@ versionCheckHook.section.md
 waf.section.md
 zig.section.md
 xcbuild.section.md
+xfce4-dev-tools.section.md
 ```
diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
new file mode 100644
index 000000000000..6c0d54a0b005
--- /dev/null
+++ b/doc/hooks/xfce4-dev-tools.section.md
@@ -0,0 +1,5 @@
+# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
+
+This setup hook attempts to run `xdt-autogen` in `xdtAutogenPhase`, which is part of `preConfigurePhases`.
+
+[]{#dontUseXdtAutogenPhase} This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.
