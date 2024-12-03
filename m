From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ps3-disc-dumper: add maintainer gepbird
Date: Tue, 03 Dec 2024 18:23:41 +0000
Message-ID: <361506.patch.3206fca3295b@nixpkgs.nixlore.dev>
In-Reply-To: <361506@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506/commits/3206fca3295b9ae9aebd52e06248fb288c7e04e1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 740e0cab131a..586d62292b79 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -44,6 +44,7 @@ buildDotnetModule rec {
     mainProgram = "ps3-disc-dumper";
     maintainers = with lib.maintainers; [
       evanjs
+      gepbird
     ];
     platforms = [ "x86_64-linux" ];
   };
