From: "Gregor Giesen" <gregor@giesen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add grgi
Date: Tue, 10 Sep 2024 13:31:05 +0000
Message-ID: <341014.patch.c52b0e6d753d@nixpkgs.nixlore.dev>
In-Reply-To: <341014@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014/commits/c52b0e6d753d126439d1ff2b5cbb147ae9bd6e93
X-GitHub-Login: grgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 30b6e40d3c19..5bc9febee0f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8341,6 +8341,14 @@
     githubId = 7385287;
     name = "Lana Black";
   };
+  grgi = {
+    name = "Gregor Giesen";
+    email = "gregor@giesen.net";
+    matrix = "@gregor:giesen.net";
+    github = "grgi";
+    githubId = 6435815;
+    keys = [ { fingerprint = "0F92 602B 1860 4476 77F4  8A67 C303 16AA C10F 3EA7"; } ];
+  };
   gridaphobe = {
     email = "eric@seidel.io";
     github = "gridaphobe";
