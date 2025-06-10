From: "maeve" <maeve@oa.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: add maeve-oake
Date: Tue, 10 Jun 2025 08:36:50 +0000
Message-ID: <415525.patch.c50851af76db@nixpkgs.nixlore.dev>
In-Reply-To: <415525@nixpkgs.nixlore.dev>
References: <415525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415525/commits/c50851af76db3f0b7b7616ed41b525016ae8c295
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a43a45351f18d86c89065283ee4da0c40a7e600b)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd31ec40c499..27a681a2febd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13389,6 +13389,13 @@
     name = "Mæve";
     keys = [ { fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2"; } ];
   };
+  maeve-oake = {
+    email = "maeve@oa.ke";
+    matrix = "@maeve:oa.ke";
+    github = "maeve-oake";
+    githubId = 38541651;
+    name = "maeve";
+  };
   mafo = {
     email = "Marc.Fontaine@gmx.de";
     github = "MarcFontaine";
