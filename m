From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] tests/lomiri-clock-app: ubuntu_font_family -> ubuntu-classic
Date: Tue, 14 May 2024 23:59:12 +0000
Message-ID: <311795.patch.2d49594644df@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795/commits/2d49594644df0819e33326c6fc02385853ffa023
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-clock-app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-clock-app.nix b/nixos/tests/lomiri-clock-app.nix
index e68b89def534..9db5cee49cf7 100644
--- a/nixos/tests/lomiri-clock-app.nix
+++ b/nixos/tests/lomiri-clock-app.nix
@@ -24,7 +24,7 @@
 
       fonts.packages = with pkgs; [
         # Intended font & helps with OCR
-        ubuntu_font_family
+        ubuntu-classic
       ];
     };
 
