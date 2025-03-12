From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] castget: Add changelog (upstream started using GitHub)
Date: Wed, 12 Mar 2025 07:51:12 +0000
Message-ID: <389161.patch.f68a79f0b75f@nixpkgs.nixlore.dev>
In-Reply-To: <389161@nixpkgs.nixlore.dev>
References: <389161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389161/commits/f68a79f0b75fd724a050cb1ea42c02a8afe86294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index 2b0af67b6d2a..f118f0f496f7 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       primarily intended for automatic, unattended downloading of podcasts.
     '';
     homepage = "https://castget.johndal.com/";
+    changelog = "https://github.com/mlj/castget/blob/${finalAttrs.version}/CHANGES.md";
     maintainers = with lib.maintainers; [ doronbehar ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
