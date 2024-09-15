From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.33-16892-7e3b8b5cd -> 0.0.33-16930-d1648dd70
Date: Sun, 15 Sep 2024 05:23:47 +0000
Message-ID: <341982.patch.9c3825f09d43@nixpkgs.nixlore.dev>
In-Reply-To: <341982@nixpkgs.nixlore.dev>
References: <341982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341982/commits/9c3825f09d434311acc9b6d7ebc73044ba88bb92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 3a272c9127e5..223055fa2b84 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -33,10 +33,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "16892-7e3b8b5cd";
-  rpcs3Version = "0.0.33-16892-7e3b8b5cd";
-  rpcs3Revision = "7e3b8b5cdb0c0579382a93d223bfb6e776999a35";
-  rpcs3Hash = "sha256-3wqJNn4/wP5f3+hUCvYjxrcuMZ6MegpuNot5Mq+DQdI=";
+  rpcs3GitVersion = "16930-d1648dd70";
+  rpcs3Version = "0.0.33-16930-d1648dd70";
+  rpcs3Revision = "d1648dd707687c336dff1397daf8a657881c230e";
+  rpcs3Hash = "sha256-Kw5Kui0jnSRZwu7wRMCPj5RgQQHbTp5O0alLNus2Jvg=";
 
   inherit (qt6Packages) qtbase qtmultimedia wrapQtAppsHook qtwayland;
 in
