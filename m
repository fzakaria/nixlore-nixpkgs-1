From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpt4all: remove polygon from maintainers
Date: Tue, 11 Feb 2025 22:27:38 +0000
Message-ID: <381298.patch.524bddb19552@nixpkgs.nixlore.dev>
In-Reply-To: <381298@nixpkgs.nixlore.dev>
References: <381298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381298/commits/524bddb19552c84bdbb9670d5db9445557a57c33
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/381298#issuecomment-2652600887
---
 pkgs/by-name/gp/gpt4all/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index ec3fc70a8e00..35b32f300c39 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "gpt4all";
     maintainers = with lib.maintainers; [
-      polygon
       titaniumtown
     ];
   };
