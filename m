From: =?utf-8?q?Boris_Pr=C3=BC=C3=9Fmann?= <docbobo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add docbobo
Date: Wed, 08 Jan 2025 17:03:39 +0000
Message-ID: <372184.patch.02b34e540f9a@nixpkgs.nixlore.dev>
In-Reply-To: <372184@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184/commits/02b34e540f9a543cffba30f14ac284d92704057e
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b504c989f4df..1068a62bf152 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5969,6 +5969,13 @@
     githubId = 466723;
     name = "David Reiss";
   };
+  docbobo = {
+    email = "docbobo@pm.me";
+    github = "docbobo";
+    githubId = 1257060;
+    name = "Boris Prüßmann";
+    keys = [ { fingerprint = "FEA5 C6A4 7600 A6ED 0052 5169 F45C 18DC 37EC 0AB0"; } ];
+  };
   dochang = {
     email = "dochang@gmail.com";
     github = "dochang";
