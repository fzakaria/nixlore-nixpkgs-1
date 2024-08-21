From: "Underknowledge" <20793849+Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] add Underknowledge to maintainer-list.nix
Date: Wed, 21 Aug 2024 12:50:23 +0000
Message-ID: <336321.patch.510da5af5d0d@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/510da5af5d0d792658454c4a164749f9730ce6b9
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b231c46fa684..a288d8146b22 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21363,6 +21363,12 @@
     githubId = 29992205;
     keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
+  underknowledge = {
+    name = "Underknowledge";
+    email = "blackhole@underknowledge.cc";
+    github = "underknowledge";
+    githubId = 20793849;
+  };
   unhammer = {
     email = "unhammer@fsfe.org";
     github = "unhammer";
