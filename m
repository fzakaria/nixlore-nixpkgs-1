From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 7.0.7 -> 7.0.8
Date: Thu, 29 Aug 2024 15:48:35 +0000
Message-ID: <338212.patch.4d4d4aba6399@nixpkgs.nixlore.dev>
In-Reply-To: <338212@nixpkgs.nixlore.dev>
References: <338212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338212/commits/4d4d4aba6399f1190d6a338b0228cba63bc2f9de
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/milestone/7729
---
 pkgs/by-name/fo/forgejo/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 4030b6158718..7693d27f5502 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "7.0.7";
-  hash = "sha256-Xk5ElAfTjbz77Jv5VMbSW7q8qJ5vhNd3daNilNzDsY4=";
+  version = "7.0.8";
+  hash = "sha256-m6yToQQFM+4g8xhs572O4n4r06xeS3DozYHtAKwMjUg=";
   npmDepsHash = "sha256-OqtYRjftwGxgW1JgMxyWd+9DndpEkd3LdQHSECc40yU=";
   vendorHash = "sha256-hfbNyCQMQzDzJxFc2MPAR4+v/qNcnORiQNbwbbIA4Nw=";
   lts = true;
