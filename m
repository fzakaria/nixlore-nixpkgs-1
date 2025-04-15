From: "Joe DeVivo" <joe@devivo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mas: 1.9.0 -> 2.1.0
Date: Tue, 15 Apr 2025 20:31:16 +0000
Message-ID: <398976.patch.f21a197432e2@nixpkgs.nixlore.dev>
In-Reply-To: <398976@nixpkgs.nixlore.dev>
References: <398976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398976/commits/f21a197432e2945edfc12eb3a8a543b95f7b5963
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index db4fa214b380..8a4b63648e42 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mas";
-  version = "1.9.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}.pkg";
-    hash = "sha256-MiSrCHLby3diTAzDPCYX1ZwdmzcHwOx/UJuWrlRJe54=";
+    hash = "sha256-pT8W/ZdNP7Fv5nyTX9vKbTa2jIk3THN1HVCmuEIibfc=";
   };
 
   nativeBuildInputs = [
