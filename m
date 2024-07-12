From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer-list: Fix formatting
Date: Fri, 12 Jul 2024 19:04:31 +0000
Message-ID: <326628.patch.78f1351fffa5@nixpkgs.nixlore.dev>
In-Reply-To: <326628@nixpkgs.nixlore.dev>
References: <326628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326628/commits/78f1351fffa52440b9ea1f3d6ff8927d876c4271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure which nixfmt version was used in
https://github.com/NixOS/nixpkgs/pull/325548, but it doesn't look like
the right one, because CI fails:
https://github.com/NixOS/nixpkgs/actions/runs/9910609620/job/27381383799?pr=326589
---
 maintainers/maintainer-list.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b05c35745055..0661a859c76c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6375,9 +6375,7 @@
     matrix = "@nico:felbinger.eu";
     github = "felbinger";
     githubId = 26925347;
-    keys = [{
-      fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4";
-    }];
+    keys = [ { fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4"; } ];
   };
   felipeqq2 = {
     name = "Felipe Silva";
