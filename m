From: "Emily Flion" <emneo@kreog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove emneo
Date: Thu, 27 Mar 2025 13:46:46 +0000
Message-ID: <393739.patch.f7fe40b33d76@nixpkgs.nixlore.dev>
In-Reply-To: <393739@nixpkgs.nixlore.dev>
References: <393739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393739/commits/f7fe40b33d7635b5f7d1f47062abc205df207497
X-GitHub-Login: emneo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emily Flion <emneo@kreog.com>
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e03316f08360..fb7ff5b63b6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7119,13 +7119,6 @@
     githubId = 13485450;
     name = "Emmanuel Rosa";
   };
-  emneo = {
-    name = "emneo";
-    email = "emneo@kreog.com";
-    github = "emneo-dev";
-    githubId = 44233177;
-    keys = [ { fingerprint = "5FD0 400D 0E78 EAF9 8431  4880 8EBF C4B9 24C6 2D20"; } ];
-  };
   emptyflask = {
     email = "jon@emptyflask.dev";
     github = "emptyflask";
