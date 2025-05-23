From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mattermost: 9.11.13 -> 9.11.16
Date: Fri, 23 May 2025 05:44:08 +0000
Message-ID: <410047.patch.455f36ae973f@nixpkgs.nixlore.dev>
In-Reply-To: <410047@nixpkgs.nixlore.dev>
References: <410047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410047/commits/455f36ae973f8852f39be1c8a62805c97b7a229f
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:

- MMSA-2025-00448 (Medium)
- MMSA-2025-00468 (Low)
- MMSA-2025-00491 (Critical)
---
 pkgs/by-name/ma/mattermost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index f96df40ffda7..399d0589569b 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -17,8 +17,8 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(9\\.11\\.[0-9]+)$";
-    version = "9.11.13";
-    srcHash = "sha256-pr753+avMUFrAPKdOs5apziZC92sgFdw9hXyNem9JNA=";
+    version = "9.11.16";
+    srcHash = "sha256-NWjAYegSufB/qRewc6yOcnLXxULGZ5DHK5+5OQ5CcBw=";
     vendorHash = "sha256-H+IquwSfKfHxXnrSTMe2tjpQj4/T4ljAp9Uz5oMi5wU=";
     npmDepsHash = "sha256-Kk0Bbx/Rs5xpwSpgpm9BSMMEMKmO6kgKgyv/oDIAZ7w=";
   },
