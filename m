From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Drop "on the local host" documentation
Date: Fri, 21 Feb 2025 15:30:03 +0000
Message-ID: <383973.patch.f36198b55b0e@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/f36198b55b0ea86685234a58ec988a2b6faf971b
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 1612cdcb8f54..cb3e7eba2bb3 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -116,8 +116,7 @@ in
       default = { };
       type = mdnsLlmnrOpts "mDNS";
       description = ''
-        Controls support for Multicast DNS (mDNS, RFC 6762[2]) on the local
-        host.
+        Controls support for Multicast DNS (mDNS, RFC 6762[2]).
       '';
     };
 
@@ -131,8 +130,7 @@ in
         ]
       );
       description = ''
-        Controls support for Link-Local Multicast Name Resolution
-        (LLMNR, RFC 4795) on the local host.
+        Controls support for Link-Local Multicast Name Resolution (LLMNR, RFC 4795).
       '';
     };
 
