From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] crc: update meta
Date: Sat, 30 Dec 2023 10:21:42 +0000
Message-ID: <277701.patch.eefb8abc5837@nixpkgs.nixlore.dev>
In-Reply-To: <277701@nixpkgs.nixlore.dev>
References: <277701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277701/commits/eefb8abc5837d0a4de07b2f6dcfde5ce6ced43cd
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- homepage is redirected to some unhelpful RH site,
  linking the actual docs instead
---
 pkgs/applications/networking/cluster/crc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index 21225857eb15..575517752c46 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -63,9 +63,11 @@ buildGoModule rec {
   passthru.updateScript = ./update.sh;
 
   meta = with lib; {
-    description = "Manages a local OpenShift 4.x cluster or a Podman VM optimized for testing and development purposes";
-    homepage = "https://crc.dev";
+    description = "Manage a local OpenShift 4.x cluster, Microshift or a Podman VM optimized for testing and development purposes";
+    homepage = "https://crc.dev/crc/getting_started/getting_started/introducing/";
+    changelog = "https://github.com/crc-org/crc/releases/tag/v${version}";
     license = licenses.asl20;
+    mainProgram = "crc";
     maintainers = with maintainers; [ matthewpi shikanime tricktron ];
   };
 }
