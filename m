From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add giggio
Date: Sat, 13 Jul 2024 23:47:51 +0000
Message-ID: <326954.patch.29eb8e694f50@nixpkgs.nixlore.dev>
In-Reply-To: <326954@nixpkgs.nixlore.dev>
References: <326954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326954/commits/29eb8e694f50c8c5ab03c3187e066258f189541b
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 907b68d41bc9..45c1d29186c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7368,6 +7368,14 @@
     github = "Gigahawk";
     githubId = 10356230;
   };
+  giggio = {
+    email = "giggio@giggio.net";
+    github = "giggio";
+    githubId = 334958;
+    matrix = "@giggio:matrix.org";
+    name = "Giovanni Bassi";
+    keys = [ { fingerprint = "275F 6749 AFD2 379D 1033  548C 1237 AB12 2E6F 4761"; } ];
+  };
   gigglesquid = {
     email = "jack.connors@protonmail.com";
     github = "gigglesquid";
