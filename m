From: "Friedrich Altheide" <11352905+FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] virtualboxGuestAdditions: add friedrichaltheide to maintainers
Date: Sun, 17 Mar 2024 09:14:02 +0000
Message-ID: <296595.patch.b7386abb63c8@nixpkgs.nixlore.dev>
In-Reply-To: <296595@nixpkgs.nixlore.dev>
References: <296595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296595/commits/b7386abb63c8f31326153570364a34b8e708c882
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/guest-additions/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 4f0868730c19..a1c2c8d09e24 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -146,7 +146,7 @@ in stdenv.mkDerivation rec {
     '';
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = "GPL";
-    maintainers = [ lib.maintainers.sander ];
+    maintainers = [ lib.maintainers.sander lib.maintainers.friedrichaltheide ];
     platforms = [ "i686-linux" "x86_64-linux" ];
     broken = stdenv.hostPlatform.is32bit && (kernel.kernelAtLeast "5.10");
   };
