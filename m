From: "Vladimir Samoylov" <pingme@cageyv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add cageyv
Date: Sun, 25 Aug 2024 06:26:15 +0000
Message-ID: <337174.patch.3524ada1634a@nixpkgs.nixlore.dev>
In-Reply-To: <337174@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174/commits/3524ada1634aff5892d20527d863faf9ca08c809
X-GitHub-Login: cageyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25802a260cff..a47807c64e3e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3177,6 +3177,15 @@
       { fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED"; }
     ];
   };
+  cageyv = {
+    email = "pingme@cageyv.dev";
+    github = "cageyv";
+    githubId = 51059484;
+    name = "Vladmir Samoylov";
+    keys = [
+      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
+    ];
+  };
   CaitlinDavitt = {
     email = "CaitlinDavitt@gmail.com";
     github = "CaitlinDavitt";
