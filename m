From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add binarycat
Date: Sat, 23 Dec 2023 21:22:02 +0000
Message-ID: <276376.patch.a2d839ccabe8@nixpkgs.nixlore.dev>
In-Reply-To: <276376@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376/commits/a2d839ccabe8f1c4a86631780be15eb21532316e
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 445aed56fe88..016da2de365f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2423,6 +2423,12 @@
     githubId = 185443;
     name = "Alexey Lebedeff";
   };
+  binarycat = {
+      email = "binarycat@envs.net";
+      github = "lolbinarycat";
+      githubId = 19915050;
+      name = "binarycat";
+  };
   binsky = {
     email = "timo@binsky.org";
     github = "binsky08";
