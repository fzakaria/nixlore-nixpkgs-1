From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vlan: add homepage
Date: Tue, 25 Mar 2025 10:30:09 +0000
Message-ID: <393043.patch.f17d336b3b70@nixpkgs.nixlore.dev>
In-Reply-To: <393043@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043/commits/f17d336b3b70d3148dd4a56c5e2feb21c381eba6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vl/vlan/package.nix b/pkgs/by-name/vl/vlan/package.nix
index f2aee7bad060..9a090459fd6f 100644
--- a/pkgs/by-name/vl/vlan/package.nix
+++ b/pkgs/by-name/vl/vlan/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "User mode programs to enable VLANs on Ethernet devices";
+    homepage = "https://www.candelatech.com/~greear/vlan.html";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     mainProgram = "vconfig";
