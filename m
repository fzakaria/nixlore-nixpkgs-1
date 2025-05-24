From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sublime4: 4192 -> 4200
Date: Sat, 24 May 2025 07:36:38 +0000
Message-ID: <410435.patch.9858a5c06043@nixpkgs.nixlore.dev>
In-Reply-To: <410435@nixpkgs.nixlore.dev>
References: <410435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410435/commits/9858a5c06043167c21ae0bfb4736318219da39da
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime/4/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index b125ad8c2896..cc602aee5516 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -5,9 +5,9 @@ let
 in
 {
   sublime4 = common {
-    buildVersion = "4192";
-    x64sha256 = "3CMorzQj+JFPTXp6PPhX6Mlcz/kJb2FM2iwUsvrhy+s=";
-    aarch64sha256 = "gVhDBac3kyDU1qIiXoN7Xf5Jvbdnif2QGuFUy2C34Mo=";
+    buildVersion = "4200";
+    x64sha256 = "NvacVRrRjuRgAr5NnFI/5UXZO2f+pnvupzHnJARLRp8=";
+    aarch64sha256 = "z0tqp06ioqqwLhRFmc+eSkI8u5VDwiH32hCVqVSVVmo=";
   } { };
 
   sublime4-dev = common {
