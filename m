From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] limine: add prince213 to maintainers
Date: Mon, 19 May 2025 03:50:11 +0000
Message-ID: <408587.patch.964e7a4215ea@nixpkgs.nixlore.dev>
In-Reply-To: <408587@nixpkgs.nixlore.dev>
References: <408587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408587/commits/964e7a4215eaffbfeae2bec81817e7826afd16b6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index cc2279f668aa..2b5d2497095d 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       lzcunt
       phip1611
+      prince213
       surfaceflinger
     ];
   };
