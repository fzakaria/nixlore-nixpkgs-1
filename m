From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update nixos/modules/programs/nist-feed.nix
Date: Mon, 29 Jan 2024 17:54:33 +0000
Message-ID: <284812.patch.01ef3c2fa21b@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/01ef3c2fa21bbb6f553a36205d2dfd27c5a41d9b
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/nist-feed.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index f1a3e68c3418..b482a2550f57 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -24,6 +24,8 @@ in
         default = "*:0/30";
         description = mdDoc ''
           How often NIST-Feed executes.
+          
+          This should be configured in the format specified in {manpage}`systemd.time(7)`
         '';
       };
     };
