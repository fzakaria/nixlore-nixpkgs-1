From: "Marius Drechsler" <marius@nixfunktioniert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mariunaise
Date: Sun, 29 Sep 2024 19:56:20 +0000
Message-ID: <345350.patch.32e11f4e9be1@nixpkgs.nixlore.dev>
In-Reply-To: <345350@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350/commits/32e11f4e9be13ed57f6a10aef6633d555e748580
X-GitHub-Login: mariunaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5c51a0805dfd..91d0331db234 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12916,6 +12916,13 @@
     github = "marijanp";
     githubId = 13599169;
   };
+  mariunaise = {
+    email = "marius@nixfunktioniert.de";
+    name = "Marius";
+    github = "mariunaise";
+    githubId = 120025370;
+    keys = [ { fingerprint = "D2B5 E3FB 7214 46C0 6D51  B565 56D4 131B A310 4777"; } ];
+  };
   marius851000 = {
     email = "mariusdavid@laposte.net";
     name = "Marius David";
