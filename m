From: "Samiser" <32001364+Samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
Date: Sun, 14 Apr 2024 20:47:27 +0000
Message-ID: <304108.patch.da935162809c@nixpkgs.nixlore.dev>
In-Reply-To: <304108@nixpkgs.nixlore.dev>
References: <304108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304108/commits/da935162809cb0b79098122337d335f6cc18bf2c
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 .../networking/cluster/nomad-device-nvidia/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
index 06e9a0b2242c..bb20deb8be73 100644
--- a/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
+++ b/pkgs/applications/networking/cluster/nomad-device-nvidia/default.nix
@@ -6,7 +6,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "hashicorp";
-    repo = pname;
+    repo = "nomad-device-nvidia";
     rev = "v${version}";
     sha256 = "sha256-jWhESp/LrNPhWbmSa5z3hZtqgcm9kStXEqP3Twssd7w=";
   };
