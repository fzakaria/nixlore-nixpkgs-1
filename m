From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.paco: 4.2.0 -> 4.2.2
Date: Tue, 07 Jan 2025 05:03:17 +0000
Message-ID: <371684.patch.704ce510229d@nixpkgs.nixlore.dev>
In-Reply-To: <371684@nixpkgs.nixlore.dev>
References: <371684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371684/commits/704ce510229dcde009a04898965a19f42d2ebcf5
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/paco/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/paco/default.nix b/pkgs/development/coq-modules/paco/default.nix
index 7f704a267969..b32528602a2d 100644
--- a/pkgs/development/coq-modules/paco/default.nix
+++ b/pkgs/development/coq-modules/paco/default.nix
@@ -15,7 +15,7 @@ mkCoqDerivation {
     lib.switch coq.coq-version [
       {
         case = range "8.13" "8.20";
-        out = "4.2.0";
+        out = "4.2.2";
       }
       {
         case = range "8.12" "8.17";
@@ -34,6 +34,8 @@ mkCoqDerivation {
         out = "1.2.8";
       }
     ] null;
+  release."4.2.2".sha256 = "sha256-qr6o45Q90FK+kkBUJ+W7QhiA0YQRb1RUwwXUpTTFt8A=";
+  release."4.2.1".sha256 = "sha256-rDYlpT2Be3gEW0IcJeSFXfXBbDZa0i99cmg0huFAwFw=";
   release."4.2.0".sha256 = "sha256-YHYtiz9hium96n3owL/C99AjJAFTlTCmmb2+ttevgMY=";
   release."4.1.2".sha256 = "sha256:1l8mwakqp4wnppsldl8wp2j24h1jvadnvrsgf35xnvdyygypjp2v";
   release."4.1.1".sha256 = "1qap8cyv649lr1s11r7h5jzdjd4hsna8kph15qy5fw24h5nx6byy";
@@ -57,6 +59,7 @@ mkCoqDerivation {
     maintainers = with lib.maintainers; [
       jwiegley
       ptival
+      damhiya
     ];
   };
 }
