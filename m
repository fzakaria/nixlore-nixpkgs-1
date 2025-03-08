From: "Rubikoid" <rubikoid@rubikoid.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Fix incorrect options in Linux kernel overriding example
Date: Sat, 08 Mar 2025 13:15:22 +0000
Message-ID: <388205.patch.d88148e06b4c@nixpkgs.nixlore.dev>
In-Reply-To: <388205@nixpkgs.nixlore.dev>
References: <388205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388205/commits/d88148e06b4c97829b72cffe58c7f9fbd035a3e3
X-GitHub-Login: Rubikoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rubikoid <rubikoid@rubikoid.ru>
---
 doc/packages/linux.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 4c3b2a3b132a..12d162dd767e 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -24,8 +24,8 @@ Assuming you are using the kernel from `pkgs.linux_latest`:
 pkgs.linux_latest.override {
   ignoreConfigErrors = true;
   autoModules = false;
-  kernelPreferBuiltin = true;
-  extraStructuredConfig = with lib.kernel; {
+  preferBuiltin = true;
+  structuredExtraConfig = with lib.kernel; {
     DEBUG_KERNEL = yes;
     FRAME_POINTER = yes;
     KGDB = yes;
