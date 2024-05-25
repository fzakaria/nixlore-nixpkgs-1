From: "Daniel Mita" <966706+m-dango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add m-dango to maintainers
Date: Sat, 25 May 2024 13:56:23 +0000
Message-ID: <314600.patch.29e952397697@nixpkgs.nixlore.dev>
In-Reply-To: <314600@nixpkgs.nixlore.dev>
References: <314600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314600/commits/29e9523976970013880a4f66de933cfb53763c9a
X-GitHub-Login: m-dango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1785b1acdb26..23dbea6168d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14177,6 +14177,15 @@
     githubId = 9636071;
     name = "Myrl Hex";
   };
+  m-dango = {
+    github = "m-dango";
+    githubId = 966706;
+    matrix = "@m-dango:beeper.com";
+    name = "Daniel Mita";
+    keys = [{
+      fingerprint = "69F7 7191 46B0 74E0 0F43 056C 6479 B966 8E88 BAFE";
+    }];
+  };
   n00b0ss = {
     email = "nixpkgs@n00b0ss.de";
     github = "n00b0ss";
