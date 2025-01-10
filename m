From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vfkit: add meta.changelog
Date: Fri, 10 Jan 2025 14:45:22 +0000
Message-ID: <372672.patch.597cb281dd15@nixpkgs.nixlore.dev>
In-Reply-To: <372672@nixpkgs.nixlore.dev>
References: <372672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372672/commits/597cb281dd1525cec1d7c16821ca3cca0238556e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index 2b7703982cf1..c18063b512b6 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -51,6 +51,7 @@ buildGoModule rec {
   meta = {
     description = "Simple command line tool to start VMs through the macOS Virtualization framework";
     homepage = "https://github.com/crc-org/vfkit";
+    changelog = "https://github.com/crc-org/vfkit/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       sarcasticadmin
