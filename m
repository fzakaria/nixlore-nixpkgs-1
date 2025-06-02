From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pilz
Date: Mon, 02 Jun 2025 12:13:57 +0000
Message-ID: <413212.patch.4eaaea6da4f7@nixpkgs.nixlore.dev>
In-Reply-To: <413212@nixpkgs.nixlore.dev>
References: <413212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413212/commits/4eaaea6da4f77214202d081d81beea6ccae7b8f6
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7c7ace795b8d..eb14ca99f8af 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19373,6 +19373,12 @@
     githubId = 7536431;
     name = "Jonas Fierlings";
   };
+  pilz = {
+    name = "Pilz";
+    email = "nix@pilz.foo";
+    github = "pilz0";
+    githubId = 48645439;
+  };
   pimeys = {
     email = "julius@nauk.io";
     github = "pimeys";
