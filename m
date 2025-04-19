From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scipopt-ug: scipVersion: 9.2.1 -> 9.2.2
Date: Sat, 19 Apr 2025 09:17:18 +0000
Message-ID: <400014.patch.9ca8bc7cafda@nixpkgs.nixlore.dev>
In-Reply-To: <400014@nixpkgs.nixlore.dev>
References: <400014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400014/commits/9ca8bc7cafda9b63609a3e1484dcd247b9c9033b
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 5905ce388596..2d52e294ceb5 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "1.0.0-beta6";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "9.2.1";
+  scipVersion = "9.2.2";
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
