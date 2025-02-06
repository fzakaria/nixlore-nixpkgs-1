From: "Remy van Velthuijsen" <remy@remysplace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add remyvv
Date: Thu, 06 Feb 2025 09:57:21 +0000
Message-ID: <379796.patch.01a9a85bbe99@nixpkgs.nixlore.dev>
In-Reply-To: <379796@nixpkgs.nixlore.dev>
References: <379796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379796/commits/01a9a85bbe9928b7fa6954662942244bbef243d7
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5570d588f74a..f5424a7d2b2a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19506,6 +19506,13 @@
     githubId = 4196789;
     name = "Nathan Ringo";
   };
+  remyvv = {
+    name = "Remy van Velthuijsen";
+    email = "remy@remysplace.de";
+    github = "remyvv";
+    githubId = 2862815;
+    keys = [ { fingerprint = "1A76 F3A3 F843 2D5F D7E5  D07B 6FD8 F273 5BEB D1FC"; } ];
+  };
   renatoGarcia = {
     email = "fgarcia.renato@gmail.com";
     github = "renatoGarcia";
