From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Thu, 07 Dec 2023 19:42:26 +0000
Message-ID: <272748.patch.649a852ca8f5@nixpkgs.nixlore.dev>
In-Reply-To: <272748@nixpkgs.nixlore.dev>
References: <272748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272748/commits/649a852ca8f55ce7cb2d12ae3271f5069e9404f9
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index f1ab50951df4..17dcfdde94c0 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -74,6 +74,8 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
+  dontUseCmakeConfigure = "true";
+
   # Meson is no longer able to pick up Boost automatically.
   # https://github.com/NixOS/nixpkgs/issues/86131
   env = {
