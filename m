From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add noghartt
Date: Mon, 06 Jan 2025 13:29:35 +0000
Message-ID: <371442.patch.e471c08b2d80@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442/commits/e471c08b2d80d220d5cdfdc8733d363d123512f6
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
