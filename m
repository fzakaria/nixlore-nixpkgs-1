From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] avalonia: update windows dependency
Date: Fri, 11 Jul 2025 12:48:25 +0000
Message-ID: <424312.patch.95afbf497426@nixpkgs.nixlore.dev>
In-Reply-To: <424312@nixpkgs.nixlore.dev>
References: <424312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424312/commits/95afbf497426b1be679844c1ef8dbb6f76f799a6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is tied to the runtime version, so it should really be provided by
the sdk packages.
---
 pkgs/by-name/av/avalonia/deps.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avalonia/deps.json b/pkgs/by-name/av/avalonia/deps.json
index 7dc3a8b6e767..87548e081ab4 100644
--- a/pkgs/by-name/av/avalonia/deps.json
+++ b/pkgs/by-name/av/avalonia/deps.json
@@ -902,8 +902,8 @@
   },
   {
     "pname": "Microsoft.WindowsDesktop.App.Ref",
-    "version": "8.0.17",
-    "hash": "sha256-/qXchS21sqnrLcJ9BmJJTQuhFhAQMsnGowGbnTGhXZk="
+    "version": "8.0.18",
+    "hash": "sha256-cuCPcAp4jRFR44Z7Ib9oFxzKTKEVD9zKchNlA6Z2OfA="
   },
   {
     "pname": "Mono.Cecil",
