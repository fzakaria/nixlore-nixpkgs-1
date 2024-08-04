From: "Michael Witrant" <mike+nixpkgs@lepton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sigmike
Date: Sun, 04 Aug 2024 12:49:12 +0000
Message-ID: <332235.patch.30f9e4bf57a1@nixpkgs.nixlore.dev>
In-Reply-To: <332235@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235/commits/30f9e4bf57a166aa3f42165d781ed2919944ba94
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fb83381fd0ea..71854b6aa632 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18830,6 +18830,12 @@
     githubId = 174749595;
     keys = [ { fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000"; } ];
   };
+  sigmike = {
+    email = "mike+nixpkgs@lepton.fr";
+    github = "sigmike";
+    githubId = 28259;
+    name = "Michael Witrant";
+  };
   sikmir = {
     email = "sikmir@disroot.org";
     matrix = "@sikmir:matrix.org";
