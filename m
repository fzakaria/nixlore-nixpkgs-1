From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cosmic-term: add HeitorAugustoLN as a maintainer
Date: Thu, 06 Mar 2025 19:04:56 +0000
Message-ID: <387686.patch.554d5379aab6@nixpkgs.nixlore.dev>
In-Reply-To: <387686@nixpkgs.nixlore.dev>
References: <387686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387686/commits/554d5379aab6808086ad5c2311e735d3f4887609
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index f39da322fdaa..f8efd682d3a4 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       ahoneybun
       nyabinary
+      HeitorAugustoLN
     ];
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-term";
