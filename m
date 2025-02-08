From: "Oliver Fawcett" <oliver@fawcetts.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ollyfg
Date: Sat, 08 Feb 2025 21:05:29 +0000
Message-ID: <380457.patch.921a7401ba3e@nixpkgs.nixlore.dev>
In-Reply-To: <380457@nixpkgs.nixlore.dev>
References: <380457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380457/commits/921a7401ba3eade987c2861aa392491755c8df81
X-GitHub-Login: ollyfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone!

I'm relatively new to Nix, and am using NixOS for my personal computer.
I'm happy to maintain packages that are used by my personal projects, though I won't be doing anything too complex or daring until I find my feet properly.

I hope this is the start of a good new chapter!
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d37138e2b3ee..7da769a0317c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17241,6 +17241,12 @@
     githubId = 1237862;
     name = "Ollie Bunting";
   };
+  ollyfg = {
+    name = "Oliver Fawcett";
+    email = "oliver@fawcetts.nz";
+    github = "ollyfg";
+    githubId = 8495389;
+  };
   oluceps = {
     email = "nixos@oluceps.uk";
     github = "oluceps";
