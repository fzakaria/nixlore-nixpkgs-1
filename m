From: "Shaurya Shubham" <me@shauryashubham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-gc: Update nix.gc.dates description to be more precise
Date: Sat, 24 Aug 2024 04:12:38 +0000
Message-ID: <336940.patch.ad1d113df262@nixpkgs.nixlore.dev>
In-Reply-To: <336940@nixpkgs.nixlore.dev>
References: <336940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336940/commits/ad1d113df262c45abcf962d28c2ee5e0415ce0c5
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
