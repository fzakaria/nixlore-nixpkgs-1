From: "Stefan Keidel" <1188614+stefankeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add maintainer
Date: Mon, 30 Dec 2024 14:52:25 +0000
Message-ID: <369416.patch.c01ec3f9a38e@nixpkgs.nixlore.dev>
In-Reply-To: <369416@nixpkgs.nixlore.dev>
References: <369416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369416/commits/c01ec3f9a38e1241a4d25bcf4bd6eb573a2912c8
X-GitHub-Login: stefankeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35002ba83698..176226b5cf51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21600,6 +21600,12 @@
     githubId = 203168;
     name = "Stefan Fehrenbach";
   };
+  stefankeidel = {
+    email = "stefan@keidel.me";
+    github = "stefankeidel";
+    githubId = 1188614;
+    name = "Stefan Keidel";
+  };
   stehessel = {
     email = "stephan@stehessel.de";
     github = "stehessel";
