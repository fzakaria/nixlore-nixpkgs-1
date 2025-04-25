From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add thevar1able
Date: Fri, 25 Apr 2025 11:47:03 +0000
Message-ID: <401723.patch.457438810ccc@nixpkgs.nixlore.dev>
In-Reply-To: <401723@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723/commits/457438810ccc0875fdda2e99b233d80350ae3a28
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de2af1f94e3a..54813fc30f55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24614,6 +24614,15 @@
     githubId = 1220572;
     name = "Christian Theune";
   };
+  thevar1able = {
+    email = "var1able+nixpkgs@var1able.network";
+    github = "thevar1able";
+    githubId = 875885;
+    name = "Konstantin Bogdanov";
+    keys = [
+      { fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1"; }
+    ];
+  };
   theverygaming = {
     name = "theverygaming";
     github = "theverygaming";
