From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lordmzte
Date: Thu, 02 May 2024 12:51:13 +0000
Message-ID: <308515.patch.31193fae9577@nixpkgs.nixlore.dev>
In-Reply-To: <308515@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515/commits/31193fae957745e6537d30ddaad2b3449942317c
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1e3ee0931840..b3ada9c038f5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11637,6 +11637,16 @@
     githubId = 5624721;
     name = "Ben Wolsieffer";
   };
+  lordmzte = {
+    name = "Moritz Thomae";
+    email = "lord@mzte.de";
+    matrix = "@lordmzte:mzte.de";
+    github = "LordMZTE";
+    githubId = 28735087;
+    keys = [{
+      fingerprint = "AB47 3D70 53D2 74CA DC2C  230C B648 02DC 33A6 4FF6";
+    }];
+  };
   lord-valen = {
     name = "Lord Valen";
     matrix = "@lord-valen:matrix.org";
