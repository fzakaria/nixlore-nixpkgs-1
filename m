From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.servant: jailbreak on 9.12
Date: Fri, 31 Jan 2025 07:00:44 +0000
Message-ID: <378212.patch.484d376a8570@nixpkgs.nixlore.dev>
In-Reply-To: <378212@nixpkgs.nixlore.dev>
References: <378212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378212/commits/484d376a85701e382e08b4d6fb2f205424185615
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 99c692d3d697..c5814419e851 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -89,6 +89,7 @@ self: super: {
   #
   lucid = doJailbreak super.lucid; # base <4.21
   ed25519 = doJailbreak super.ed25519; # https://github.com/thoughtpolice/hs-ed25519/issues/39
+  servant = doJailbreak super.servant; # base < 4.21
 
   # Test suite issues
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
