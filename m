From: "Shaurya Shubham" <me@shauryashubham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update nix.gc.dates description to be more precise
Date: Fri, 23 Aug 2024 13:50:12 +0000
Message-ID: <336783.patch.df29c82a134a@nixpkgs.nixlore.dev>
In-Reply-To: <336783@nixpkgs.nixlore.dev>
References: <336783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336783/commits/df29c82a134afedf93d794526104b2ddce46d5f1
X-GitHub-Login: coolshaurya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-gc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 9caca5d74079..69b25d6ae648 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -26,7 +26,7 @@ in
           How often or when garbage collection is performed. For most desktop and server systems
           a sufficient garbage collection is once a week.
 
-          The format is described in
+          This value must be a calendar event in the format specified by
           {manpage}`systemd.time(7)`.
         '';
       };
