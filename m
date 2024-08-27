From: "Edgar Vincent" <e-v@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add edgar-vincent
Date: Tue, 27 Aug 2024 20:02:43 +0000
Message-ID: <337782.patch.f450e5517f0c@nixpkgs.nixlore.dev>
In-Reply-To: <337782@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782/commits/f450e5517f0c55ea620971689eca5d576138c894
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed5817f57801..c4d8d7ec2cfc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5767,6 +5767,14 @@
     githubId = 119483;
     name = "Matthew Brown";
   };
+  edgar-vincent = {
+    name = "Edgar Vincent";
+    email = "e-v@posteo.net";
+    matrix = "@edgar.vincent:matrix.org";
+    github = "edgar-vincent";
+    githubId = 63352906;
+    keys = [ { fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B"; } ];
+  };
   edlimerkaj = {
     name = "Edli Merkaj";
     email = "edli.merkaj@identinet.io";
