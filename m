From: "Haris" <67912527+HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add HarisDotParis to maintainer list
Date: Mon, 23 Jun 2025 16:15:31 +0000
Message-ID: <419313.patch.f94795487d7b@nixpkgs.nixlore.dev>
In-Reply-To: <419313@nixpkgs.nixlore.dev>
References: <419313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419313/commits/f94795487d7b50e99b42dd03956e862a1d88de0b
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9a62b7b0bdfc..a1b7fe1aba70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9792,6 +9792,13 @@
     name = "Martin Hardselius";
     keys = [ { fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; } ];
   };
+  HarisDotParis = {
+    name = "Haris";
+    email = "nix.dev@haris.paris";
+    matrix = "@haris:haris.paris";
+    github = "HarisDotParis";
+    githubId = 67912527;
+  };
   harryposner = {
     email = "nixpkgs@harryposner.com";
     github = "harryposner";
