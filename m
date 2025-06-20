From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ryzen-smu: add aleksana as maintainer
Date: Fri, 20 Jun 2025 07:48:47 +0000
Message-ID: <418359.patch.625754c6ffaa@nixpkgs.nixlore.dev>
In-Reply-To: <418359@nixpkgs.nixlore.dev>
References: <418359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418359/commits/625754c6ffaa5d329ea3a1797bfcb3dd2c9799d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ryzen-smu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
index cdeac45c8e1d..c0704ffe41d2 100644
--- a/pkgs/os-specific/linux/ryzen-smu/default.nix
+++ b/pkgs/os-specific/linux/ryzen-smu/default.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       Cryolitia
       phdyellow
+      aleksana
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "monitor_cpu";
