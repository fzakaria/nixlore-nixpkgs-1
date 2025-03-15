From: "sportshead" <me@sportshead.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sportshead
Date: Sat, 15 Mar 2025 15:05:02 +0000
Message-ID: <390159.patch.29c9e2504210@nixpkgs.nixlore.dev>
In-Reply-To: <390159@nixpkgs.nixlore.dev>
References: <390159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390159/commits/29c9e25042101d1c1e057474dbec65096bccd113
X-GitHub-Login: sportshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7cd876b19c7d..e38c0d738331 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22460,6 +22460,13 @@
     githubId = 47164123;
     name = "Spoonbaker";
   };
+  sportshead = {
+    email = "me@sportshead.dev";
+    github = "sportshead";
+    githubId = 32637656;
+    name = "sportshead";
+    keys = [ { fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0"; } ];
+  };
   sprock = {
     email = "rmason@mun.ca";
     github = "sprock";
