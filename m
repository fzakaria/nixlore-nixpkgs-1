From: "Kaede Akino" <i@akinokae.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add akinokaede
Date: Thu, 22 Aug 2024 10:57:18 +0000
Message-ID: <336520.patch.1ed7591af52e@nixpkgs.nixlore.dev>
In-Reply-To: <336520@nixpkgs.nixlore.dev>
References: <336520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336520/commits/1ed7591af52e8a324b37c64fb9bf5c9bc820eb27
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6cf4d333b72..e93e660469a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -810,6 +810,14 @@
     github = "akho";
     githubId = 104951;
   };
+  akinokaede = {
+    name = "Kaede Akino";
+    email = "i@akinokae.de";
+    matrix = "@akinokaedechan:matrix.org";
+    github = "AkinoKaede";
+    githubId = 26006258;
+    keys = [ { fingerprint = "7EB9 8F86 532B F7D2 C83E  E7FD F8A5 9385 C0FC 9E4E"; } ];
+  };
   akkesm = {
     name = "Alessandro Barenghi";
     email = "alessandro.barenghi@tuta.io";
