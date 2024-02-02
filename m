From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add presto8
Date: Fri, 02 Feb 2024 02:00:43 +0000
Message-ID: <285686.patch.cc04583e4f90@nixpkgs.nixlore.dev>
In-Reply-To: <285686@nixpkgs.nixlore.dev>
References: <285686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285686/commits/cc04583e4f90e0bfee63a2c813abedcceac1ba8b
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e8614d23c9b..0a75decac0ff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15185,6 +15185,16 @@
     githubId = 11898437;
     name = "Florian Ströger";
   };
+  presto8 = {
+    name = "Preston Hunt";
+    email = "me@prestonhunt.com";
+    matrix = "@presto8:matrix.org";
+    github = "presto8";
+    githubId = 246631;
+    keys = [{
+      fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52";
+    }];
+  };
   priegger = {
     email = "philipp@riegger.name";
     github = "priegger";
