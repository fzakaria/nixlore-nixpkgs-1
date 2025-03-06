From: "Zev Isert" <dev@zevisert.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add zevisert
Date: Thu, 06 Mar 2025 19:33:49 +0000
Message-ID: <387698.patch.b92a8ddb8127@nixpkgs.nixlore.dev>
In-Reply-To: <387698@nixpkgs.nixlore.dev>
References: <387698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387698/commits/b92a8ddb81278e5774d69b42d447eeefcad674c9
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e6e2579a742..8352d7a3db67 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30118,6 +30118,16 @@
     githubId = 39456023;
     name = "Mike Yim";
   };
+  zevisert = {
+    email = "dev@zevisert.ca";
+    github = "zevisert";
+    githubId = 11222441;
+    name = "Zev Isert";
+    keys = [
+      { fingerprint = "BBA2 3AB2 60EA 8DD3 9889  F234 C530 8063 6561 2531"; }
+      { fingerprint = "897B 6DF1 D6FC 152C 9347  486D 042F 1F94 C62D DB03"; }
+    ];
+  };
   zfnmxt = {
     name = "zfnmxt";
     email = "zfnmxt@zfnmxt.com";
