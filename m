From: "Jakob Stechow" <jakob.stechow@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add invertedEcho
Date: Wed, 04 Jun 2025 15:05:22 +0000
Message-ID: <413940.patch.83f18c9cbdf6@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940/commits/83f18c9cbdf66466a580511925c46ef621e4cd7c
X-GitHub-Login: invertedEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5314a22833d1..911473e3c593 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10744,6 +10744,13 @@
     name = "Antoine Labarussias";
     keys = [ { fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E"; } ];
   };
+  invertedEcho = {
+    email = "jakob.stechow@pm.me";
+    github = "invertedEcho";
+    githubId = 80119822;
+    name = "Jakob Stechow";
+    keys = [ { fingerprint = "3A1D 9065 FF53 B4EB FB26  BC7A 46C7 6661 69A1 1502"; } ];
+  };
   invokes-su = {
     email = "nixpkgs-commits@deshaw.com";
     github = "invokes-su";
