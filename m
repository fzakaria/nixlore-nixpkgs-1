From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpl-gpu-rt: Add to driversi686Linux
Date: Fri, 18 Oct 2024 18:30:31 +0000
Message-ID: <349593.patch.b78865f0b256@nixpkgs.nixlore.dev>
In-Reply-To: <349593@nixpkgs.nixlore.dev>
References: <349593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349593/commits/b78865f0b256dc1349cab426414c748fea3e7ff2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0557a51ad6cf..66c85e0cea8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19322,7 +19322,8 @@ with pkgs;
       mesa-demos
       libva-vdpau-driver
       libvdpau-va-gl
-      vdpauinfo;
+      vdpauinfo
+      vpl-gpu-rt;
   };
 
   drogon = callPackage ../development/libraries/drogon { };
