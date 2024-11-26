From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make OpenEMS build on aarch64
Date: Tue, 26 Nov 2024 21:24:18 +0000
Message-ID: <359424.patch.0b05a5d3d589@nixpkgs.nixlore.dev>
In-Reply-To: <359424@nixpkgs.nixlore.dev>
References: <359424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359424/commits/0b05a5d3d589a6563c180bf13258f02be66557cd
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/openems/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
index 864b120993d9..77998781a55b 100644
--- a/pkgs/applications/science/electronics/openems/default.nix
+++ b/pkgs/applications/science/electronics/openems/default.nix
@@ -64,6 +64,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ matthuszagh ];
     platforms = platforms.linux;
-    badPlatforms = platforms.aarch64;
   };
 }
