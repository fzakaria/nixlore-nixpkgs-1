From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/meson.section.md: fix syntax to unbreak CI
Date: Fri, 27 Oct 2023 00:35:50 +0000
Message-ID: <263680.patch.3745e8111c6b@nixpkgs.nixlore.dev>
In-Reply-To: <263680@nixpkgs.nixlore.dev>
References: <263680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263680/commits/3745e8111c6b49d13e37f30a419e4514bc0e5f7e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing due to this typo
---
 doc/hooks/meson.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
index dc261271326a..981df0056438 100644
--- a/doc/hooks/meson.section.md
+++ b/doc/hooks/meson.section.md
@@ -48,7 +48,7 @@ Disables using Meson’s `installPhase`.
 
 Controls the flags passed to meson install.
 
-### `mesonInstallTags` (#mesoninstalltags)
+### `mesonInstallTags` {#mesoninstalltags}
 
 Tags specified here will be passed to Meson as via `--tags` during
 installation and controls which components will be installed.
