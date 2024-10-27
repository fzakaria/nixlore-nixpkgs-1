From: "Niklas Gollenstede" <gollenstede@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/rkvm: fix manual generation
Date: Sun, 27 Oct 2024 15:40:05 +0000
Message-ID: <351687.patch.1c60a4c00350@nixpkgs.nixlore.dev>
In-Reply-To: <351687@nixpkgs.nixlore.dev>
References: <351687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351687/commits/1c60a4c0035061410597d93c084b27b3cdc5c42c
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rkvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
index d14d7797e623..183c6975fdb3 100644
--- a/nixos/modules/services/misc/rkvm.nix
+++ b/nixos/modules/services/misc/rkvm.nix
@@ -109,7 +109,7 @@ in
         description = ''
           A list of keys that, when pressed simultaneously, switch between the clients registered at the server (for this, the server itself is considered a client).
 
-          _A list of available key names is available at <https://github.com/htrefil/rkvm/blob/${cfg.package.version}/switch-keys.md>._
+          _A list of available key names is available at <https://github.com/htrefil/rkvm/blob/master/switch-keys.md>._
         '';
       };
 
@@ -120,7 +120,7 @@ in
         type = types.str;
         example = "192.168.0.123:5258";
         description = ''
-          An RKVM server's internet socket address, either IPv4 or IPv6.
+          Hostname or IPv4/6 address and port number of the `rkvm` server to connect to.
         '';
       };
     };
