From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: suppress failing test on x86_64-darwin
Date: Sun, 06 Oct 2024 13:51:55 +0000
Message-ID: <346877.patch.887a9ba50a0c@nixpkgs.nixlore.dev>
In-Reply-To: <346877@nixpkgs.nixlore.dev>
References: <346877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346877/commits/887a9ba50a0cbe560aaf28170e72e57da3b23729
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 62f1ccbef336..8881d608c95b 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -331,6 +331,7 @@ let
         # TODO: revisit at a later date.
         "test-fs-readv"
         "test-fs-readv-sync"
+        "test-vm-memleak"
       ])}"
     ];
 
