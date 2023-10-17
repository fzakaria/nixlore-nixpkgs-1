From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etcher: 1.19.0 -> 1.19.3
Date: Tue, 17 Oct 2023 11:46:16 +0000
Message-ID: <261626.patch.b77d00dfb097@nixpkgs.nixlore.dev>
In-Reply-To: <261626@nixpkgs.nixlore.dev>
References: <261626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261626/commits/b77d00dfb0971bb390613b6239e01009e4effb97
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 352842373755..c1990af9ad9e 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "etcher";
-  version = "1.19.0";
+  version = "1.19.3";
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
-    hash = "sha256-twxBZfzDlvJ8Vmn4bbxWBc3gB03Do7Cvw3ownl0rxtY=";
+    hash = "sha256-JXGaDa8MdDKtdNvnLGmVihNvGrhux2OtgBS94qqrLb8=";
   };
 
   nativeBuildInputs = [
