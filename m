From: =?utf-8?q?=E7=BA=B3=E8=A5=BF=E5=A6=B2_=C2=B7_Nahida?= <me@nahida.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add Buer-Nahida
Date: Sun, 09 Feb 2025 16:30:33 +0000
Message-ID: <380665.patch.f952816b2fee@nixpkgs.nixlore.dev>
In-Reply-To: <380665@nixpkgs.nixlore.dev>
References: <380665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380665/commits/f952816b2fee68bcc99f2cab7bb7f04dc643549b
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
