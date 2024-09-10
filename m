From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootOrangePi5Plus: expose
Date: Tue, 10 Sep 2024 07:35:49 +0000
Message-ID: <340947.patch.e13fbae7cb26@nixpkgs.nixlore.dev>
In-Reply-To: <340947@nixpkgs.nixlore.dev>
References: <340947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340947/commits/e13fbae7cb266182c0710c8257b5624646ce14d4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #340945, I cherry-picked this from another worktree and
forgot to add this too.

uboot builds have to be explicitly also listed in all-packages.nix.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7d7090ab678..f05250c36af9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27167,6 +27167,7 @@ with pkgs;
     ubootOlimexA64Teres1
     ubootOrangePi3
     ubootOrangePi5
+    ubootOrangePi5Plus
     ubootOrangePiPc
     ubootOrangePiZeroPlus2H5
     ubootOrangePiZero
