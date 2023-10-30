From: "Andreas Erdes" <socialcoms@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add CompileTime
Date: Mon, 30 Oct 2023 19:50:15 +0000
Message-ID: <264430.patch.b7a7ec94b2f5@nixpkgs.nixlore.dev>
In-Reply-To: <264430@nixpkgs.nixlore.dev>
References: <264430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264430/commits/b7a7ec94b2f589e2b0947ca0dbd306321dd51b84
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a5642144d5c..fb093b5b7c76 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3504,6 +3504,12 @@
     githubId = 40290417;
     name = "Seb Blair";
   };
+  CompileTime = {
+    email = "socialcoms@posteo.de";
+    github = "Compile-Time";
+    githubId = 18414241;
+    name = "Andreas Erdes";
+  };
   confus = {
     email = "con-f-use@gmx.net";
     github = "con-f-use";
