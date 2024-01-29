From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update nixos/modules/programs/nist-feed.nix
Date: Mon, 29 Jan 2024 17:54:31 +0000
Message-ID: <284812.patch.21e4e81528fa@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/21e4e81528fafd6defe54dd2e7f6140390e30392
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/nist-feed.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index e4fbf8f7012c..ff315db88ccc 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -14,7 +14,8 @@ in
         type = types.str;
         default = "-l -s CRITICAL";
         description = mdDoc ''
-          Arguments to provide to NIST-Feed, see a full list at https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed
+          Arguments to provide to NIST-Feed, see a full list at
+          <https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed>
         '';
       };
 
