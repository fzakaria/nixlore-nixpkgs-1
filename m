From: "uxodb" <20535246+uxodb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add uxodb
Date: Fri, 10 Jan 2025 06:34:26 +0000
Message-ID: <372568.patch.ddca1e6f3523@nixpkgs.nixlore.dev>
In-Reply-To: <372568@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568/commits/ddca1e6f3523516ded661ae966158ef529bf971d
X-GitHub-Login: uxodb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a3cc89d57ed7..1c2db749149b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23756,6 +23756,12 @@
     githubId = 2212422;
     name = "uwap";
   };
+  uxodb = {
+    name = "uxodb";
+    matrix = "@uxodb:matrix.org";
+    github = "uxodb";
+    githubId = 20535246;
+  };
   V = {
     name = "V";
     email = "v@anomalous.eu";
