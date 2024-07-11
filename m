From: =?utf-8?q?Dennis_Vestergaard_V=C3=A6rum?= <github@varum.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add dvaerum
Date: Thu, 11 Jul 2024 19:14:44 +0000
Message-ID: <326368.patch.dc819a20684e@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368/commits/dc819a20684e68f94271c8431c3af1a3d311ef07
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35ee264175a0..a886d93ae701 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5536,6 +5536,12 @@
     name = "Duncan Dean";
     keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
   };
+  dvaerum = {
+    email = "nixpkgs-maintainer@varum.dk";
+    github = "dvaerum";
+    githubId = 6872940;
+    name = "Dennis Værum";
+  };
   dvn0 = {
     email = "git@dvn.me";
     github = "dvn0";
