From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add hxtmdev
Date: Sun, 28 Jul 2024 19:22:07 +0000
Message-ID: <330715.patch.1723e8a25dda@nixpkgs.nixlore.dev>
In-Reply-To: <330715@nixpkgs.nixlore.dev>
References: <330715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330715/commits/1723e8a25ddace99dd1e73b30efef2f22a3fc2a5
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 73e45ec4cf31..7bde8b255e05 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8435,6 +8435,12 @@
     githubId = 19296926;
     keys = [ { fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3"; } ];
   };
+  hxtmdev = {
+    email = "daniel@hxtm.dev";
+    name = "Daniel Höxtermann";
+    github = "hxtmdev";
+    githubId = 7771007;
+  };
   hypersw = {
     email = "baltic@hypersw.net";
     github = "hypersw";
