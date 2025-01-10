From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vfkit: add phaer to maintainers
Date: Fri, 10 Jan 2025 14:45:21 +0000
Message-ID: <372672.patch.213e610de480@nixpkgs.nixlore.dev>
In-Reply-To: <372672@nixpkgs.nixlore.dev>
References: <372672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372672/commits/213e610de4806337ebc894d1d1a861aa599cc0c0
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfkit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index e1ffb2984c04..2b7703982cf1 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -52,7 +52,10 @@ buildGoModule rec {
     description = "Simple command line tool to start VMs through the macOS Virtualization framework";
     homepage = "https://github.com/crc-org/vfkit";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sarcasticadmin ];
+    maintainers = with lib.maintainers; [
+      sarcasticadmin
+      phaer
+    ];
     platforms = lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     mainProgram = "vfkit";
