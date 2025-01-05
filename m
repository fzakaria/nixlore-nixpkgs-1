From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add noghartt
Date: Sun, 05 Jan 2025 21:27:02 +0000
Message-ID: <371262.patch.e471c08b2d80@nixpkgs.nixlore.dev>
In-Reply-To: <371262@nixpkgs.nixlore.dev>
References: <371262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371262/commits/e471c08b2d80d220d5cdfdc8733d363d123512f6
X-GitHub-Login: noghartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3f96a51a540..6f2d2bc82426 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16392,6 +16392,12 @@
     githubId = 810877;
     name = "Tom Doggett";
   };
+  noghartt = {
+    name = "noghartt";
+    email = "nix@noghartt.dev";
+    github = "noghartt";
+    githubId = 47952043;
+  };
   noisersup = {
     email = "patryk@kwiatek.xyz";
     github = "noisersup";
