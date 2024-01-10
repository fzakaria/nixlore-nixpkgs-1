From: "Max Haland" <maximilian.haland@serco-na.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mabster314
Date: Wed, 10 Jan 2024 18:21:14 +0000
Message-ID: <280084.patch.43dfca3054a2@nixpkgs.nixlore.dev>
In-Reply-To: <280084@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084/commits/43dfca3054a273392b58681c1bd8ce222657e11b
X-GitHub-Login: mabster314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 00a362698ed5..0e9d9f6f4143 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11133,6 +11133,15 @@
     githubId = 42545625;
     name = "Maas Lalani";
   };
+  mabster314 = {
+    name = "Max Haland";
+    email = "max@haland.org";
+    github = "mabster314";
+    githubId = 5741741;
+    keys = [{
+      fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8";
+    }];
+  };
   macalinao = {
     email = "me@ianm.com";
     name = "Ian Macalinao";
