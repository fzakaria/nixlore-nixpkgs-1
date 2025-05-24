From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README.md: fix NixOS logo
Date: Sat, 24 May 2025 08:36:09 +0000
Message-ID: <410443.patch.c75ec4137fec@nixpkgs.nixlore.dev>
In-Reply-To: <410443@nixpkgs.nixlore.dev>
References: <410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410443/commits/c75ec4137fecda300945bd18d06cc4c214e01958
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(default and light theme)

https://nixos.org/logo/nixos-hires.png gives a "Not found" error
and https://nixos.org itself uses an (inline) SVG,
so let's go for the default logo SVG from nixos-artwork.

(cherry picked from commit e21379218ce8549e73d46cce9a9ff8d0c82295d4)
---
 README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index fc275f69e4f4..a4d9d0515b69 100644
--- a/README.md
+++ b/README.md
@@ -1,9 +1,9 @@
 <p align="center">
   <a href="https://nixos.org">
     <picture>
-      <source media="(prefers-color-scheme: light)" srcset="https://nixos.org/logo/nixos-hires.png">
+      <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos.svg">
       <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png">
-      <img src="https://nixos.org/logo/nixos-hires.png" width="500px" alt="NixOS logo">
+      <img src="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos.svg" width="500px" alt="NixOS logo">
     </picture>
   </a>
 </p>
