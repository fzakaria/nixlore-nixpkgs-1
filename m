From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ps3-disc-dumper: add maintainer gepbird
Date: Fri, 13 Dec 2024 18:18:34 +0000
Message-ID: <364983.patch.b11ef1d2d668@nixpkgs.nixlore.dev>
In-Reply-To: <364983@nixpkgs.nixlore.dev>
References: <364983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364983/commits/b11ef1d2d6682412fca3ca5ba19395778eb48f60
X-GitHub-Login: corngood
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
