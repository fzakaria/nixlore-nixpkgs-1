From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Full: init
Date: Tue, 17 Oct 2023 20:53:37 +0000
Message-ID: <261717.patch.7a9691f369ef@nixpkgs.nixlore.dev>
In-Reply-To: <261717@nixpkgs.nixlore.dev>
References: <261717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261717/commits/7a9691f369ef712e2f62c579d684ceee0893aedf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was apparently forgotten, when 3.12 was introduced.
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4fedc425879..2801dd11ad7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17912,6 +17912,12 @@ with pkgs;
     bluezSupport = true;
     x11Support = true;
   };
+  python312Full = python312.override {
+    self = python312Full;
+    pythonAttr = "python312Full";
+    bluezSupport = true;
+    x11Support = true;
+  };
   python313Full = python313.override {
     self = python313Full;
     pythonAttr = "python313Full";
