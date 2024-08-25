From: "nix-julia" <nix-julia@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-d2: add comment for disabling tests
Date: Sun, 25 Aug 2024 20:12:57 +0000
Message-ID: <337327.patch.cef0e103c71d@nixpkgs.nixlore.dev>
In-Reply-To: <337327@nixpkgs.nixlore.dev>
References: <337327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337327/commits/cef0e103c71d6a8b14586d75bac695256b980369
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-d2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
index 8b30e7fea45c..346b9fb82ead 100644
--- a/pkgs/by-name/md/mdbook-d2/package.nix
+++ b/pkgs/by-name/md/mdbook-d2/package.nix
@@ -17,6 +17,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoHash = "sha256-lZ92vvRYXEBMx6ka8RP1wXctf73QNp5rNE8n7O96AEc=";
+  # disabling tests because integration tests don't pass
   doCheck = false;
 
   buildInputs = lib.optionals stdenv.isDarwin [
