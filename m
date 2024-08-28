From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] uwsm: add kai-tub to maintainers
Date: Wed, 28 Aug 2024 18:55:27 +0000
Message-ID: <337999.patch.0ec42ae1d58e@nixpkgs.nixlore.dev>
In-Reply-To: <337999@nixpkgs.nixlore.dev>
References: <337999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337999/commits/0ec42ae1d58e76f463b6510706a33b1c785470ff
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2253528614
(cherry picked from commit 57e277704b821e74bbd238f287e5bbba99818a77)
---
 pkgs/by-name/uw/uwsm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 669cbd123a5a..0ce4b0bcd08f 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -65,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Universal wayland session manager";
     homepage = "https://github.com/Vladimir-csp/uwsm";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ johnrtitor ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+      kai-tub
+    ];
     platforms = lib.platforms.linux;
   };
 })
