From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yubico-piv-tool: add dev, man outputs
Date: Wed, 06 Dec 2023 16:46:56 +0000
Message-ID: <272509.patch.de7db40cfe27@nixpkgs.nixlore.dev>
In-Reply-To: <272509@nixpkgs.nixlore.dev>
References: <272509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272509/commits/de7db40cfe275c6462407d9dc4bb9fe01c7d682a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubico-piv-tool/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
index 825c5fddd1f6..dfa7f75671f6 100644
--- a/pkgs/tools/misc/yubico-piv-tool/default.nix
+++ b/pkgs/tools/misc/yubico-piv-tool/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
   pname = "yubico-piv-tool";
   version = "2.4.1";
 
+  outputs = [ "out" "dev" "man" ];
+
   src = fetchurl {
     url = "https://developers.yubico.com/yubico-piv-tool/Releases/yubico-piv-tool-${version}.tar.gz";
     hash = "sha256-oaqYtrF06yunfyleCMmAWYupR/aXsbcHygjHbPPdzms=";
