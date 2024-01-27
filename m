From: "Max Haland" <maximilian.haland@serco-na.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mabster314
Date: Sat, 27 Jan 2024 18:24:31 +0000
Message-ID: <284312.patch.4453d4a80d15@nixpkgs.nixlore.dev>
In-Reply-To: <284312@nixpkgs.nixlore.dev>
References: <284312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284312/commits/4453d4a80d1555a3c201823286db425e85cff0c7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43dfca3054a273392b58681c1bd8ce222657e11b)
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 993b6154f604..a3e6205dd864 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10889,6 +10889,15 @@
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
