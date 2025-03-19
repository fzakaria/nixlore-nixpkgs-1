From: "mcpar-land" <john@mcpar.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mcparland
Date: Wed, 19 Mar 2025 17:31:15 +0000
Message-ID: <391330.patch.9cb2b9a4ebae@nixpkgs.nixlore.dev>
In-Reply-To: <391330@nixpkgs.nixlore.dev>
References: <391330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391330/commits/9cb2b9a4ebae9f43001360167069ffb7f4dbe3f1
X-GitHub-Login: mcpar-land
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index df560b7f3e23..a66cc798a834 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15134,6 +15134,13 @@
     githubId = 158568;
     name = "Matthias C. M. Troffaes";
   };
+  mcparland = {
+    email = "john@mcpar.land";
+    github = "mcpar-land";
+    githubId = 55669980;
+    name = "John McParland";
+    keys = [ { fingerprint = "39D2 171D D733 C718 DD21  285E B326 E14B 05D8 7A4E"; } ];
+  };
   McSinyx = {
     email = "cnx@loang.net";
     github = "McSinyx";
