From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: 9.11.11 -> 9.11.13
Date: Sun, 04 May 2025 22:34:43 +0000
Message-ID: <404234.patch.77ad3ac9ccd1@nixpkgs.nixlore.dev>
In-Reply-To: <404234@nixpkgs.nixlore.dev>
References: <404234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404234/commits/77ad3ac9ccd16704f422bdf6e670d0c907100474
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 1ab21f50f013..f96df40ffda7 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -17,9 +17,9 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(9\\.11\\.[0-9]+)$";
-    version = "9.11.11";
-    srcHash = "sha256-ugFGb85Oolg9pXeNi2JFKWQ4eebmdr/O3xIGbKGFSvQ=";
-    vendorHash = "sha256-h/hcdVImU3wFp7BGHS/TxYBEWGv9v06y8etaz9OrHTA=";
+    version = "9.11.13";
+    srcHash = "sha256-pr753+avMUFrAPKdOs5apziZC92sgFdw9hXyNem9JNA=";
+    vendorHash = "sha256-H+IquwSfKfHxXnrSTMe2tjpQj4/T4ljAp9Uz5oMi5wU=";
     npmDepsHash = "sha256-Kk0Bbx/Rs5xpwSpgpm9BSMMEMKmO6kgKgyv/oDIAZ7w=";
   },
 }:
