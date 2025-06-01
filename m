From: "Christoffer Hald Christensen" <chrishald@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corectrl: Fixed typo in environment variable name
Date: Sun, 01 Jun 2025 05:11:29 +0000
Message-ID: <412832.patch.3c2df3aa9f07@nixpkgs.nixlore.dev>
In-Reply-To: <412832@nixpkgs.nixlore.dev>
References: <412832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412832/commits/3c2df3aa9f0744ffb78b03a75a414b485f6980d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b30085a48b8f429d2ee7eb93887ed2f4cf417b8c)
---
 pkgs/by-name/co/corectrl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index 33dcafd2cf21..fdeaddbd30ab 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-tools
   ];
 
-  qrWrapperArgs = [
+  qtWrapperArgs = [
     "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
   ];
 
