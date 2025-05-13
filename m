From: "Kevin van Zonneveld" <kevin@vanzonneveld.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update maintainer-list.nix
Date: Tue, 13 May 2025 08:14:21 +0000
Message-ID: <406699.patch.9bfbf9c8269d@nixpkgs.nixlore.dev>
In-Reply-To: <406699@nixpkgs.nixlore.dev>
References: <406699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406699/commits/9bfbf9c8269db14a5cec4885ed269eeffb979773
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f96cb396fbc3..a57aaffd0f6c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -537,6 +537,12 @@
       }
     ];
   };
+  Acconut = {
+    email = "marius@transloadit.com";
+    github = "Acconut";
+    githubId = 1375043;
+    name = "Marius Kleidl";
+  };
   acesyde = {
     name = "Pierre-Emmanuel Mercier";
     email = "acesyde@gmail.com";
@@ -13423,6 +13429,12 @@
     githubId = 58425080;
     name = "Viktor Pocedulić";
   };
+  kvz = {
+    email = "kevin@transloadit.com";
+    github = "kvz";
+    githubId = 26752;
+    name = "Kevin van Zonneveld";
+  };
   kwaa = {
     name = "藍+85CD";
     email = "kwa@kwaa.dev";
