From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add pbsbot
Date: Sat, 03 Aug 2024 22:51:21 +0000
Message-ID: <332098.patch.055f9ee3e1af@nixpkgs.nixlore.dev>
In-Reply-To: <332098@nixpkgs.nixlore.dev>
References: <332098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332098/commits/055f9ee3e1af29294b5468841ee97c4429ee69f3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26e72ef2bc1f..6527272dec9a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15684,6 +15684,12 @@
     githubId = 434254;
     name = "Pavel Borzenkov";
   };
+  pbsbot = {
+    name = "pbsds bot";
+    email = "pbsbot@pbsds.net";
+    github = "pbsbot";
+    githubId = 11412567;
+  };
   pbsds = {
     name = "Peder Bergebakken Sundt";
     email = "pbsds@hotmail.com";
