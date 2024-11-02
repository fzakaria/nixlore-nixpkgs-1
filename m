From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: mark as broken
Date: Sat, 02 Nov 2024 21:27:43 +0000
Message-ID: <353222.patch.729859dd6a12@nixpkgs.nixlore.dev>
In-Reply-To: <353222@nixpkgs.nixlore.dev>
References: <353222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353222/commits/729859dd6a12cc53171c93c79b60f836eef8a13d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/openroad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
index cae21d7bba4b..05e9e6eb64f1 100644
--- a/pkgs/applications/science/electronics/openroad/default.nix
+++ b/pkgs/applications/science/electronics/openroad/default.nix
@@ -128,5 +128,6 @@ mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ trepetti ];
     platforms = platforms.linux;
+    broken = true; # last successful build 2024-06-30
   };
 }
