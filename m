From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainer list
Date: Sun, 23 Mar 2025 17:59:51 +0000
Message-ID: <392467.patch.984badc237bc@nixpkgs.nixlore.dev>
In-Reply-To: <392467@nixpkgs.nixlore.dev>
References: <392467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392467/commits/984badc237bc0a7db5dac12ed83e3b8843586376
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b0962c0bc285..9c7f2bb50b72 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16193,17 +16193,17 @@
     github = "MrTarantoga";
     githubId = 53876219;
   };
-  mrupnikm = {
-    github = "mrupnikm";
-    githubId = 93078189;
-    name = "Matic Rupnik";
-  };
   mrtnvgr = {
     name = "Egor Martynov";
     github = "mrtnvgr";
     githubId = 48406064;
     keys = [ { fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; } ];
   };
+  mrupnikm = {
+    github = "mrupnikm";
+    githubId = 93078189;
+    name = "Matic Rupnik";
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
