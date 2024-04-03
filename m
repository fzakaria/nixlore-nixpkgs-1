From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stubby: update homepage
Date: Wed, 03 Apr 2024 00:55:25 +0000
Message-ID: <301095.patch.ecf98f673082@nixpkgs.nixlore.dev>
In-Reply-To: <301095@nixpkgs.nixlore.dev>
References: <301095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301095/commits/ecf98f67308207ce6effaeb6c9f259171a80efef
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolution:

    stubby.meta.homepage
    → https://dnsprivacy.org/wiki/x/JYAT
    → HTTP 302 https://dnsprivacy.org/wiki/pages/tinyurl.action?urlIdentifier=JYAT
    → HTTP 302 https://dnsprivacy.org/wiki/display/DP/DNS+Privacy+Daemon+-+Stubby
    → HTTP 301 https://dnsprivacy.org/wiki/display/DP/DNS+Privacy+Daemon+-+Stubby/
    → meta refresh http://dnsprivacy.org/dns_privacy_daemon_-_stubby/
    → HTTP 301 https://dnsprivacy.org/dns_privacy_daemon_-_stubby/
---
 pkgs/development/libraries/getdns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
index 95844e36f3a0..96ebc4fb865d 100644
--- a/pkgs/development/libraries/getdns/default.nix
+++ b/pkgs/development/libraries/getdns/default.nix
@@ -86,7 +86,7 @@ in rec {
           Privacy resolver increasing end user privacy. Stubby is developed by
           the getdns team.
         '';
-        homepage = "https://dnsprivacy.org/wiki/x/JYAT";
+        homepage = "https://dnsprivacy.org/dns_privacy_daemon_-_stubby/";
       };
   };
 
