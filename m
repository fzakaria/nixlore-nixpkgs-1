From: "hmelder" <service@hugomelder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add hmelder to maintainer-list.nix
Date: Sun, 21 Jan 2024 19:39:05 +0000
Message-ID: <282675.patch.541ad5596da2@nixpkgs.nixlore.dev>
In-Reply-To: <282675@nixpkgs.nixlore.dev>
References: <282675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282675/commits/541ad5596da271ac134f5f64b030b3a6072fadd0
X-GitHub-Login: hmelder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d1584235d84..bea5c8adae77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7561,6 +7561,12 @@
       fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9";
     }];
   };
+	hmelder = {
+    email = "contact@hugomelder.com";
+    github = "hmelder";
+    githubId = 45601940;
+    name = "Hugo Melder";
+	};
   hmenke = {
     name = "Henri Menke";
     email = "henri@henrimenke.de";
