From: "LoganBarnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add logan-barnett
Date: Sat, 18 Nov 2023 22:01:17 +0000
Message-ID: <268378.patch.96f0aa9b6df6@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378/commits/96f0aa9b6df6e74cf5409881df13a53f9dad203f
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e06b75291e32..65d5afca2358 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12031,6 +12031,15 @@
     githubId = 918448;
     name = "Anthony Lodi";
   };
+  logan-barnett = {
+    email = "logustus+nixpkgs@gmail.com";
+    github = "LoganBarnett";
+    githubId = 27005;
+    keys = [{
+      fingerprint = "3F29 5F7D 2427 6467 A9B2  3459 41E4 6FB1 ACEA 3EF0";
+    }];
+    name = "Logan Barnett";
+  };
   logo = {
     email = "logo4poop@protonmail.com";
     matrix = "@logo4poop:matrix.org";
