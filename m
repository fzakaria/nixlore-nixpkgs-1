From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/66] nixos/coturn: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:04 +0000
Message-ID: <381524.patch.cc896ed9cc25@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/cc896ed9cc25eddba3cb0fa02845b51e1231b67a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/coturn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 8a0d08f6d9cb..2c89c3a12fb5 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -171,7 +171,7 @@ in
           This feature can be used with the long-term authentication mechanism, only.
           This feature purpose is to support "TURN Server REST API", see
           "TURN REST API" link in the project's page
-          https://github.com/coturn/coturn/
+          <https://github.com/coturn/coturn/>
 
           This option is used with timestamp:
 
