From: "Lucas Portela" <contato.koish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add nicekoishi
Date: Thu, 25 Jul 2024 04:46:02 +0000
Message-ID: <329818.patch.118fa7dff8f1@nixpkgs.nixlore.dev>
In-Reply-To: <329818@nixpkgs.nixlore.dev>
References: <329818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329818/commits/118fa7dff8f1edd090448f0d8aeb16f0a039c0f6
X-GitHub-Login: nicekoishi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cba9fce1d529..03fdafc6cdc0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14456,6 +14456,13 @@
     github = "nicegamer7";
     githubId = 8083772;
   };
+  nicekoishi = {
+    name = "Lucas Portela";
+    email = "contato.koish@gmail.com";
+    github = "nicekoishi";
+    githubId = 89671198;
+    keys = [ { fingerprint = "A02F C5E4 48AB 3435 CAFA  5DE0 9F72 6CE9 91F7 ACD8"; } ];
+  };
   nickcao = {
     name = "Nick Cao";
     email = "nickcao@nichi.co";
