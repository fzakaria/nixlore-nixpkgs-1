From: "Vri" <vrifox@vrifox.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer: add vrifox
Date: Sun, 25 Aug 2024 10:08:32 +0000
Message-ID: <337217.patch.83df8cead352@nixpkgs.nixlore.dev>
In-Reply-To: <337217@nixpkgs.nixlore.dev>
References: <337217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337217/commits/83df8cead3521bb8d4986ccac780c525097d2ac8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25802a260cff..58a487d7a603 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21911,6 +21911,14 @@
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
