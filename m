From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{redmine,murmur}: Add Felix Singer as maintainer
Date: Sun, 22 Sep 2024 06:18:29 +0000
Message-ID: <343653.patch.421d1b8974dc@nixpkgs.nixlore.dev>
In-Reply-To: <343653@nixpkgs.nixlore.dev>
References: <343653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343653/commits/421d1b8974dc3a12c26e1326a7f237e6d5c477bc
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm maintaining the associated packages. So it makes sense to add myself
to their modules as well.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix      | 1 +
 nixos/modules/services/networking/murmur.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index af1773dab267..026e4eae6d70 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -448,4 +448,5 @@ in
 
   };
 
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
 }
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 41d8ab4058bc..85676d29f2b1 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -406,4 +406,6 @@ in
       }
     '';
   };
+
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
 }
