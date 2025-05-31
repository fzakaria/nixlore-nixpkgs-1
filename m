From: "Christoffer Hald Christensen" <chrishald@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corectrl: Fixed typo in environment variable name
Date: Sat, 31 May 2025 21:52:31 +0000
Message-ID: <412770.patch.b30085a48b8f@nixpkgs.nixlore.dev>
In-Reply-To: <412770@nixpkgs.nixlore.dev>
References: <412770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412770/commits/b30085a48b8f429d2ee7eb93887ed2f4cf417b8c
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
