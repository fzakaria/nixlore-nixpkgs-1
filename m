From: "Vri" <vrifox@vrifox.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer: add vrifox
Date: Mon, 26 Aug 2024 22:20:00 +0000
Message-ID: <337575.patch.29e54dda68d2@nixpkgs.nixlore.dev>
In-Reply-To: <337575@nixpkgs.nixlore.dev>
References: <337575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337575/commits/29e54dda68d2807998c86365f65f5eba0c3a46c8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83df8cead3521bb8d4986ccac780c525097d2ac8)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7e3f45435799..6c41940a3a51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20934,6 +20934,14 @@
     githubId = 230381;
     name = "Daniel Nilsson";
   };
+  vrifox = {
+    email = "vrifox@vrifox.cc";
+    github = "vrifox";
+    githubId = 109021367;
+    keys = [ { fingerprint = "413C 73F0 C5BD 6318 826A  42D9 D400 98E5 B60B 2197"; } ];
+    matrix = "@vri:cozy.town";
+    name = "Vri";
+  };
   vrinek = {
     email = "vrinek@hey.com";
     github = "vrinek";
