From: "alikindsys" <alice@blocovermelho.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add alikindsys
Date: Tue, 11 Mar 2025 21:04:20 +0000
Message-ID: <389089.patch.d69db6997b97@nixpkgs.nixlore.dev>
In-Reply-To: <389089@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089/commits/d69db6997b975ab7abd9f81ebe33fd8ccd66107b
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3d03f99db7f..202946cb4f7b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1162,6 +1162,16 @@
     githubId = 30437811;
     name = "Alex Andrews";
   };
+  alikindsys = {
+    email = "alice@blocovermelho.org";
+    github = "alikindsys";
+    githubId = 36565196;
+    name = "Alikind System";
+
+    keys = [{
+      fingerprint = "7D31 15DC D912 C15A 2781  F7BB 511C B44B C752 2A89";
+    }];
+  };
   alirezameskin = {
     email = "alireza.meskin@gmail.com";
     github = "alirezameskin";
