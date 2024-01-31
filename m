From: "Alex Kireeff" <alexkireeff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] * added maintainer
Date: Wed, 31 Jan 2024 23:44:11 +0000
Message-ID: <285389.patch.0d9e9e84f3f4@nixpkgs.nixlore.dev>
In-Reply-To: <285389@nixpkgs.nixlore.dev>
References: <285389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285389/commits/0d9e9e84f3f40d6ce3bcd4802f72e3f3506d5ef4
X-GitHub-Login: alexkireeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 21633564e80b..ad2dd489a1d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -838,6 +838,11 @@
      githubId = 49982580;
      name = "Alexander Fuchs";
   };
+  alexkireeff = {
+    name = "alex kireeff";
+    github = "alexkireeff";
+    githubId = 63164030;
+  };
   alexnortung = {
     name = "alexnortung";
     email = "alex_nortung@live.dk";
