From: "Jeidnx" <jeidnx@domainhier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jeidnx
Date: Thu, 18 Jul 2024 10:34:29 +0000
Message-ID: <328144.patch.50b8fc0e949a@nixpkgs.nixlore.dev>
In-Reply-To: <328144@nixpkgs.nixlore.dev>
References: <328144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328144/commits/50b8fc0e949ab2ed0f7f5b17d38736eb13871a12
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6a7c05290e65..bab1776de9ff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9309,6 +9309,14 @@
     githubId = 9425955;
     name = "Jean-François Labonté";
   };
+  jeidnx = {
+    email = "nixpkgs@spacegli.de";
+    matrix = "@jeidnx:spacegli.de";
+    name = "Jeidnx";
+    github = "Jeidnx";
+    githubId = 55414029;
+    keys = [ { fingerprint = "CB44 8F07 3F4E 8379 2BB7  8B94 105B 77A5 4C91 A746"; } ];
+  };
   jensbin = {
     email = "jensbin+git@pm.me";
     github = "jensbin";
