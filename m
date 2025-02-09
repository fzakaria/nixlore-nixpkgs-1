From: =?utf-8?q?=E7=BA=B3=E8=A5=BF=E5=A6=B2_=C2=B7_Nahida?= <me@nahida.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add Buer-Nahida
Date: Sun, 09 Feb 2025 15:14:59 +0000
Message-ID: <380654.patch.5e0ac1a7294d@nixpkgs.nixlore.dev>
In-Reply-To: <380654@nixpkgs.nixlore.dev>
References: <380654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380654/commits/5e0ac1a7294deb90c2f69e68db1e841953669301
X-GitHub-Login: Buer-Nahida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4cedbee5d97..78e5fd17894a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3516,6 +3516,13 @@
     githubId = 2379774;
     name = "Sean Buckley";
   };
+  Buer-Nahida = {
+    email = "me@nahida.im";
+    github = "Buer-Nahida";
+    githubId = 139795416;
+    name = "纳西妲 · Nahida";
+    keys = [ { fingerprint = "58E6 9E46 96C3 046A DB4E  314C B7CF AB72 643B 5A6B"; } ];
+  };
   bugworm = {
     email = "bugworm@zoho.com";
     github = "bugworm";
