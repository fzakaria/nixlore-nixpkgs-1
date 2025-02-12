From: "jervw" <jervw@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jervw
Date: Wed, 12 Feb 2025 21:07:37 +0000
Message-ID: <381544.patch.da2d3e462f7c@nixpkgs.nixlore.dev>
In-Reply-To: <381544@nixpkgs.nixlore.dev>
References: <381544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381544/commits/da2d3e462f7c24585bd7823f7683c9c4b80b1713
X-GitHub-Login: jervw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b5e4bc5296aa..7b5e08fb4877 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10794,6 +10794,13 @@
     githubId = 42114389;
     name = "Jerry Starke";
   };
+  jervw = {
+    email = "jervw@pm.me";
+    github = "jervw";
+    githubId = 53620688;
+    name = "Jere Vuola";
+    keys = [ { fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895"; } ];
+  };
   jeschli = {
     email = "jeschli@gmail.com";
     github = "0mbi";
