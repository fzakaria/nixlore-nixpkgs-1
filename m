From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k3s: k3s_1_31 -> k3s_1_32
Date: Sun, 12 Jan 2025 12:19:23 +0000
Message-ID: <373173.patch.35505caf6bc7@nixpkgs.nixlore.dev>
In-Reply-To: <373173@nixpkgs.nixlore.dev>
References: <373173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373173/commits/35505caf6bc76444a0b4239e1b19325b2d32539b
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump k3s (latest) alias from k3s_1_31 to k3s_1_32.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b012cdf3fdc7..d8d3221e03fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14090,7 +14090,7 @@ with pkgs;
     k3s_1_31
     k3s_1_32
     ;
-  k3s = k3s_1_31;
+  k3s = k3s_1_32;
 
   kapow = libsForQt5.callPackage ../applications/misc/kapow { };
 
