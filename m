From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add max
Date: Mon, 15 Jul 2024 22:15:20 +0000
Message-ID: <327496.patch.94a133b22ef3@nixpkgs.nixlore.dev>
In-Reply-To: <327496@nixpkgs.nixlore.dev>
References: <327496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327496/commits/94a133b22ef34b73eaf75f7712146fb5837ddd2f
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e906187a9152..ec92f8cba451 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12660,6 +12660,13 @@
     name = "Matthias Wimmer";
     keys = [ { fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898"; } ];
   };
+  max = {
+    email = "max+nixpkgs@privatevoid.net";
+    matrix = "@max:privatevoid.net";
+    github = "max-privatevoid";
+    githubId = 55053574;
+    name = "Max Headroom";
+  };
   max-amb = {
     email = "max_a@e.email";
     github = "max-amb";
