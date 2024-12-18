From: "Aaron Honeycutt" <aaronhoneycutt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoneybun adopts system76 packages
Date: Wed, 18 Dec 2024 17:42:00 +0000
Message-ID: <366236.patch.a9247dd7c227@nixpkgs.nixlore.dev>
In-Reply-To: <366236@nixpkgs.nixlore.dev>
References: <366236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366236/commits/a9247dd7c2273250d71a4ee44e6d3927ea1eda44
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/system76-acpi/default.nix | 1 +
 pkgs/os-specific/linux/system76/default.nix      | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/system76-acpi/default.nix b/pkgs/os-specific/linux/system76-acpi/default.nix
index 55935adc3dda..299129a7f025 100644
--- a/pkgs/os-specific/linux/system76-acpi/default.nix
+++ b/pkgs/os-specific/linux/system76-acpi/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
+    maintainers = with lib.maintainers; [ ahoneybun ];
     license = [ licenses.gpl2Only ];
     platforms = [
       "i686-linux"
diff --git a/pkgs/os-specific/linux/system76/default.nix b/pkgs/os-specific/linux/system76/default.nix
index 80ec862c4c4f..202cf7bb8999 100644
--- a/pkgs/os-specific/linux/system76/default.nix
+++ b/pkgs/os-specific/linux/system76/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    maintainers = with lib.maintainers; [ ahoneybun ];
     license = [ lib.licenses.gpl2Plus ];
     platforms = [
       "i686-linux"
