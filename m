From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nginx: drop description parts regarding old nginx versions
Date: Sun, 05 May 2024 22:08:16 +0000
Message-ID: <309392.patch.d1fba6e09937@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392/commits/d1fba6e09937e364c3c6ceab4c37866cbd305523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index edced0414b53..392af557a18a 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -176,9 +176,7 @@ with lib;
       description = ''
         Whether to listen for and reject all HTTPS connections to this vhost. Useful in
         [default](#opt-services.nginx.virtualHosts._name_.default)
-        server blocks to avoid serving the certificate for another vhost. Uses the
-        `ssl_reject_handshake` directive available in nginx versions
-        1.19.4 and above.
+        server blocks to avoid serving the certificate for another vhost.
       '';
     };
 
@@ -189,7 +187,6 @@ with lib;
         Whether to enable kTLS support.
         Implementing TLS in the kernel (kTLS) improves performance by significantly
         reducing the need for copying operations between user space and the kernel.
-        Required Nginx version 1.21.4 or later.
       '';
     };
 
