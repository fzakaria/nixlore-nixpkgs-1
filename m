From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpredict-unstable: Remove version comment
Date: Wed, 28 May 2025 20:09:06 +0000
Message-ID: <411868.patch.497892159df4@nixpkgs.nixlore.dev>
In-Reply-To: <411868@nixpkgs.nixlore.dev>
References: <411868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411868/commits/497892159df48f67ec27bc6a20d33b638cb4d8e6
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index 54b9fe5e824c..7d8f43238c06 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -10,7 +10,6 @@
   goocanvas2 = goocanvas3;
 }).overrideAttrs
   (finalAttrs: {
-    # Next version is 2.4.0
     version = "2.2.1-unstable-2024-09-17";
 
     src = fetchFromGitHub {
