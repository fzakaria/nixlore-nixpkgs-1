From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Update all-packages.nix remove the useless comment i added recently
Date: Tue, 15 Jul 2025 18:28:12 +0000
Message-ID: <425528.patch.ead87fee93cb@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/ead87fee93cb9ae48bb7ab7e253f2026c3c201b9
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d132b0a4fa4..1f6cde488533 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15220,8 +15220,6 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  # xfox = callPackage ../by-name/xf/xfox { };
-
   plasma-applet-volumewin7mixer =
     libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer
       { };
