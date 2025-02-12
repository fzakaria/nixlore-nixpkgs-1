From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/66] nixos/discourse: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:19 +0000
Message-ID: <381524.patch.cbd16ae17c97@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/cbd16ae17c976c3b59464dc802a5b3f4dbb8afeb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/discourse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index d91249aa0ddf..1d7b3c2ff7be 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -427,7 +427,7 @@ in
               ]);
             default = null;
             description = ''
-              Authentication type to use, see https://api.rubyonrails.org/classes/ActionMailer/Base.html
+              Authentication type to use, see <https://api.rubyonrails.org/classes/ActionMailer/Base.html>
             '';
           };
 
@@ -443,7 +443,7 @@ in
             type = lib.types.str;
             default = "peer";
             description = ''
-              How OpenSSL checks the certificate, see https://api.rubyonrails.org/classes/ActionMailer/Base.html
+              How OpenSSL checks the certificate, see <https://api.rubyonrails.org/classes/ActionMailer/Base.html>
             '';
           };
 
