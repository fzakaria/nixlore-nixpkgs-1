From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add taoky
Date: Mon, 19 Aug 2024 21:02:43 +0000
Message-ID: <335919.patch.c7768f4df4d2@nixpkgs.nixlore.dev>
In-Reply-To: <335919@nixpkgs.nixlore.dev>
References: <335919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335919/commits/c7768f4df4d2ab24834ddfcd660c3600975242e4
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fd6c293a7ad..555ce38cbd5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19909,6 +19909,12 @@
     githubId = 1901799;
     name = "Nathan van Doorn";
   };
+  taoky = {
+    email = "me@taoky.moe";
+    github = "taoky";
+    githubId = 2109893;
+    name = "Keyu Tao";
+  };
   taranarmo = {
     email = "taranarmo@gmail.com";
     github = "taranarmo";
