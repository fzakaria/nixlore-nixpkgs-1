From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add airopi
Date: Sat, 12 Dec 2026 18:59:09 +0000
Message-ID: <601473.patch.b3a603628f4a@nixpkgs.nixlore.dev>
In-Reply-To: <601473@nixpkgs.nixlore.dev>
References: <601473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601473/commits/b3a603628f4a470efe67ba2903757fbe4b815629
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a81aaadde37030b13a73b23a6ccbdb16ce368af4)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a6235f7837ac..d183aca22a7d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -913,6 +913,13 @@
     githubId = 21955960;
     email = "airone01@proton.me";
   };
+  airopi = {
+    email = "pi@airopi.dev";
+    github = "AiroPi";
+    githubId = 47398145;
+    matrix = "@pi:airopi.dev";
+    name = "airopi";
+  };
   airrnot = {
     name = "airRnot";
     github = "airRnot1106";
