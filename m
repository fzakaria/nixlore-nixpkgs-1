From: "CryoMyst" <CryoMyst@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add CryoMyst to maintainer-list.nix
Date: Fri, 05 Jan 2024 03:59:24 +0000
Message-ID: <278832.patch.17863c8ef419@nixpkgs.nixlore.dev>
In-Reply-To: <278832@nixpkgs.nixlore.dev>
References: <278832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278832/commits/17863c8ef41983ce960cfe5d8039fa63cba059be
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 471d97cb1bc0..31f623831ac2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3877,6 +3877,12 @@
       fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7";
     }];
   };
+  CryoMyst= {
+    name = "CryoMyst";
+    email = "CryoMyst@hotmail.com";
+    github = "CryoMyst";
+    githubId = 38846413;
+  };
   cryptix = {
     email = "cryptix@riseup.net";
     github = "cryptix";
