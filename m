From: "Wakimizu" <wakimizu@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add wakimizu
Date: Thu, 01 May 2025 09:02:48 +0000
Message-ID: <403253.patch.6775e5dd51a6@nixpkgs.nixlore.dev>
In-Reply-To: <403253@nixpkgs.nixlore.dev>
References: <403253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403253/commits/6775e5dd51a65c4403726ddd053409d06a1dba02
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e01dccf0b163..05e5f14d6afa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25950,6 +25950,13 @@
     githubId = 52650;
     name = "Marc Busqué";
   };
+  wakimizu = {
+    name = "Wakimizu";
+    email = "wakimizu@disroot.org";
+    github = "wkmz";
+    githubId = 201233278;
+    keys = [ { fingerprint = "DC26 6E53 B39C 1C49 3AA8  4721 6029 1109 6C62 5EC7"; } ];
+  };
   wakira = {
     name = "Sheng Wang";
     email = "sheng@a64.work";
