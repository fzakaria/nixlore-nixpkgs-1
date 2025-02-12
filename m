From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/66] nixos/ddclient: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:05 +0000
Message-ID: <381524.patch.c0bdb05e1713@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/c0bdb05e1713de6994a0415ef31283abf300c37e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ddclient.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 31c85770ee59..4e6197164731 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -123,7 +123,7 @@ in
         default = "dyndns2";
         type = str;
         description = ''
-          Protocol to use with dynamic DNS provider (see https://ddclient.net/protocols.html ).
+          Protocol to use with dynamic DNS provider (see <https://ddclient.net/protocols.html> ).
         '';
       };
 
