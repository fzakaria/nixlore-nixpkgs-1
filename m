From: "John Schmidt" <john@schmidthaus.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add p4p4j0hn
Date: Wed, 19 Jun 2024 22:00:50 +0000
Message-ID: <321125.patch.7e3ddae8312e@nixpkgs.nixlore.dev>
In-Reply-To: <321125@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125/commits/7e3ddae8312eb399943cb4b6d1a6b5f74098bf02
X-GitHub-Login: p4p4j0hn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 87051d27b230..7f680e4767c3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15313,6 +15313,14 @@
     github = "p3psi-boo";
     githubId = 43925055;
   };
+  p4p4j0hn = {
+    name = "John Schmidt";
+    email = "john@schmidthaus.rocks";
+    matrix = "@p4p4j0hn:gnulinux.club";
+    github = "p4p4j0hn";
+    githubId = 119713522;
+    keys = [ { fingerprint = "A792 08BD 70D0 2F18 19AB  0AFD 1972 A1A7 296A 2156"; } ];
+  };
   pabloaul = {
     email = "contact@nojus.org";
     github = "pabloaul";
