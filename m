From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kminion: 2.2.6 -> 2.2.7
Date: Mon, 04 Mar 2024 08:15:56 +0000
Message-ID: <293189.patch.ba751420e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <293189@nixpkgs.nixlore.dev>
References: <293189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293189/commits/ba751420e2d287a7d10005818ddf4e7aa7253e28
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/km/kminion/package.nix | 2 +-
 pkgs/by-name/km/kminion/update.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index d42092a7234d..04f66333e43c 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "kafka-minion";
-  version = "2.2.6";
+  version = "2.2.7";
 
   src = fetchFromGitHub {
     owner = "redpanda-data";
diff --git a/pkgs/by-name/km/kminion/update.sh b/pkgs/by-name/km/kminion/update.sh
index a19179340a5f..38173cd69ffc 100644
--- a/pkgs/by-name/km/kminion/update.sh
+++ b/pkgs/by-name/km/kminion/update.sh
@@ -1,4 +1,4 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-update common-updater-scripts
+#!nix-shell -i bash -p nix-update
 
 nix-update kminion
