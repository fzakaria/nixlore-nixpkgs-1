From: "Dan Sully" <dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mas: 1.9.0 -> 2.0.0
Date: Sun, 13 Apr 2025 14:35:00 +0000
Message-ID: <398387.patch.5e7dea10cce4@nixpkgs.nixlore.dev>
In-Reply-To: <398387@nixpkgs.nixlore.dev>
References: <398387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398387/commits/5e7dea10cce48fa20354b209d7cc3f96d30d3083
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index db4fa214b380..d79c5aa1868e 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mas";
-  version = "1.9.0";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}.pkg";
-    hash = "sha256-MiSrCHLby3diTAzDPCYX1ZwdmzcHwOx/UJuWrlRJe54=";
+    hash = "sha256-ffcc397025191798e098a4d91df7af9c174d1370a10bbe7dc95e56b19986c3a8";
   };
 
   nativeBuildInputs = [
