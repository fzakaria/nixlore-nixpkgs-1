From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.10.0 -> 1.10.1
Date: Thu, 17 Oct 2024 11:40:53 +0000
Message-ID: <349266.patch.76ae387ff3c7@nixpkgs.nixlore.dev>
In-Reply-To: <349266@nixpkgs.nixlore.dev>
References: <349266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349266/commits/76ae387ff3c75f4629f2b8643ce114be71699d6b
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sing-box/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index de32e43f16a0..9af7b4365cc1 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "sing-box";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "SagerNet";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-VCx9fxtyCEwcwDCvbeOsW/oafHSSRwVrwX/aaKzgauQ=";
+    hash = "sha256-WGlYaD4u9M1hfT+L6Adc5gClIYOkFsn4c9FAympmscQ=";
   };
 
-  vendorHash = "sha256-zRGawshd+t1eN5CBSmWnyFPKPa8ClZv5k7xFG1qKeU4=";
+  vendorHash = "sha256-lyZ2Up1SSaRGvai0gGtq43MSdHfXc2PuxflSbASYZ4A=";
 
   tags = [
     "with_quic"
