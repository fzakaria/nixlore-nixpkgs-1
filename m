From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] factorio: fix factorio_2 for by-name migration
Date: Tue, 05 Nov 2024 11:26:28 +0000
Message-ID: <353803.patch.71869788f4a7@nixpkgs.nixlore.dev>
In-Reply-To: <353803@nixpkgs.nixlore.dev>
References: <353803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353803/commits/71869788f4a75ae5555ab1ad967c9dc77f2fc8ee
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is spiritually a merge conflict resolution but I'm putting it in a
separate commit to minimise the difference from the cherry-pick source.
---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b436b70c89ad..fcfaf2ebc54a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36662,13 +36662,13 @@ with pkgs;
 
   factorio_1-demo = factorio-demo;
 
-  factorio_2 = factorio.override { versionsJson = ../games/factorio/versions.json; };
+  factorio_2 = factorio.override { versionsJson = ../by-name/fa/factorio/versions.json; };
 
-  factorio_2-experimental = factorio-experimental.override { versionsJson = ../games/factorio/versions.json; };
+  factorio_2-experimental = factorio-experimental.override { versionsJson = ../by-name/fa/factorio/versions.json; };
 
-  factorio_2-headless = factorio-headless.override { versionsJson = ../games/factorio/versions.json; };
+  factorio_2-headless = factorio-headless.override { versionsJson = ../by-name/fa/factorio/versions.json; };
 
-  factorio_2-headless-experimental = factorio-headless-experimental.override { versionsJson = ../games/factorio/versions.json; };
+  factorio_2-headless-experimental = factorio-headless-experimental.override { versionsJson = ../by-name/fa/factorio/versions.json; };
 
   # there is no factorio_2-demo
 
