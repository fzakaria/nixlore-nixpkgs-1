From: "Yang, Bo" <bo.yang@protonbase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 18:24:45 +0000
Message-ID: <328498.patch.d307ae5d5271@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498/commits/d307ae5d5271a35ab749c5585ca225a001bf86d9
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/opengl.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/packages/opengl.section.md b/doc/packages/opengl.section.md
index f4d282267a07..d570d0a05141 100644
--- a/doc/packages/opengl.section.md
+++ b/doc/packages/opengl.section.md
@@ -10,6 +10,6 @@ The NixOS desktop or other non-headless configurations are the primary target fo
 
 ## Nix on GNU/Linux {#nix-on-gnulinux}
 
-If you are using a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of `libglvnd` and `mesa.drivers` in `LD_LIBRARY_PATH`. For Mesa drivers, the Linux kernel version doesn't have to match nixpkgs.
+If you are using a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider launching OpenGL-dependent programs from Nixpkgs built with Nixpkgs versions of `libglvnd`, and ensuring `mesa.drivers` in `LD_LIBRARY_PATH`. For Mesa drivers, the Linux kernel version doesn't have to match nixpkgs.
 
 For proprietary video drivers, you might have luck with also adding the corresponding video driver package.
