From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vmware-workstation: update meta attrs
Date: Fri, 04 Apr 2025 10:06:00 +0000
Message-ID: <395985.patch.18ba6d1375ea@nixpkgs.nixlore.dev>
In-Reply-To: <395985@nixpkgs.nixlore.dev>
References: <395985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395985/commits/18ba6d1375eac5b2c268fd670a6eadeba60cdfc2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmware-workstation/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 3d3652bb1ec2..15c33f2a521b 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -372,10 +372,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Industry standard desktop hypervisor for x86-64 architecture";
-    homepage = "https://www.vmware.com/products/workstation-pro.html";
+    homepage = "https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
+    mainProgram = "vmware";
     maintainers = with lib.maintainers; [
       cawilliamson
       deinferno
