From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/profiles/minimal: remove inaccurate listing of what the module does
Date: Sat, 14 Sep 2024 03:46:45 +0000
Message-ID: <341736.patch.c2c458930606@nixpkgs.nixlore.dev>
In-Reply-To: <341736@nixpkgs.nixlore.dev>
References: <341736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341736/commits/c2c45893060638adf1959993c62ea7ad4aa9c333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles/minimal.section.md | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
index 76d9585a0bd3..f66a261f4179 100644
--- a/nixos/doc/manual/configuration/profiles/minimal.section.md
+++ b/nixos/doc/manual/configuration/profiles/minimal.section.md
@@ -1,8 +1,3 @@
 # Minimal {#sec-profile-minimal}
 
-This profile defines a small NixOS configuration. It does not contain any
-graphical stuff. It's a very short file that enables
-[noXlibs](#opt-environment.noXlibs), sets
-[](#opt-i18n.supportedLocales) to
-only support the user-selected locale,
-and [disables packages' documentation](#opt-documentation.enable).
+This profile defines a small, headless NixOS configuration. It does that by removing optional modules and bits only required for graphical installations.
