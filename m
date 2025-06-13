From: "Alden Parker" <ajparker1401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add aldenparker
Date: Fri, 13 Jun 2025 00:53:09 +0000
Message-ID: <416308.patch.68790e2e8dd3@nixpkgs.nixlore.dev>
In-Reply-To: <416308@nixpkgs.nixlore.dev>
References: <416308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416308/commits/68790e2e8dd37913cae88a1692d531f5819e4b25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32dd53594cbfefa1b2ec6aa1124461d8568eab74)
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b5108a61158..3951c245165c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1069,6 +1069,11 @@
       }
     ];
   };
+  aldenparker = {
+    github = "aldenparker";
+    githubId = 32986873;
+    name = "Alden Parker";
+  };
   aldoborrero = {
     email = "aldoborrero+nixos@pm.me";
     github = "aldoborrero";
