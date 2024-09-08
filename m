From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add ben9986
Date: Sun, 08 Sep 2024 21:55:31 +0000
Message-ID: <340606.patch.9265dc644827@nixpkgs.nixlore.dev>
In-Reply-To: <340606@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606/commits/9265dc6448274c63df3ff00ea283e9cc819ca446
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2aa4845b8096..8ac2efe16c8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2463,6 +2463,13 @@
     github = "beezow";
     githubId = 42082156;
   };
+  ben9986 = {
+    name = "Ben Carmichael";
+    email = "ben9986.unvmn@passinbox.com";
+    github = "ben9986";
+    githubId = 38633150;
+    keys = [ { fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0"; } ];
+  };
   benaryorg = {
     name = "benaryorg";
     email = "binary@benary.org";
