From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add solomonv
Date: Sat, 08 Mar 2025 00:32:09 +0000
Message-ID: <388091.patch.d8e037bf9160@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091/commits/d8e037bf91604b36327548ecdfb36488258f07c9
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308003209.oTs1SOPFdZ_UvydPfXKZ09kiQvVyKrLrmeJWPCTvgSA@z>

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e2ab158a4f3a..d5d0ed4da8fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28385,6 +28385,12 @@
     githubId = 73885403;
     keys = [ { fingerprint = "F779 4E05 D8BB A608 73D0  1312 4FD6 B0D5 1C9A B6BD"; } ];
   };
+  solomonv = {
+    name = "Solomon Victorino";
+    github = "sgvictorino";
+    githubId = 9170316;
+    matrix = "@solomon:pub.solar";
+  };
   solson = {
     email = "scott@solson.me";
     matrix = "@solson:matrix.org";
