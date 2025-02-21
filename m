From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Slight documentation improvement
Date: Fri, 21 Feb 2025 15:30:02 +0000
Message-ID: <383973.patch.b40501e4bfcf@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/b40501e4bfcfb98de7fd360d9a30c9a40062df6d
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index efe3c2de13fc..1612cdcb8f54 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -116,8 +116,8 @@ in
       default = { };
       type = mdnsLlmnrOpts "mDNS";
       description = ''
-        Controls Multicast DNS (mDNS) support
-        (RFC 6762[2]) on the local host.
+        Controls support for Multicast DNS (mDNS, RFC 6762[2]) on the local
+        host.
       '';
     };
 
@@ -131,8 +131,8 @@ in
         ]
       );
       description = ''
-        Controls Link-Local Multicast Name Resolution (LLMNR) support
-        (RFC 4795) on the local host.
+        Controls support for Link-Local Multicast Name Resolution
+        (LLMNR, RFC 4795) on the local host.
       '';
     };
 
