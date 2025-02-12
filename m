From: =?utf-8?q?Jakob_Sch=C3=B6ttl?= <jschoett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookstack: fix syntax in option example
Date: Wed, 12 Feb 2025 08:18:16 +0000
Message-ID: <381392.patch.0b117a31eca0@nixpkgs.nixlore.dev>
In-Reply-To: <381392@nixpkgs.nixlore.dev>
References: <381392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381392/commits/0b117a31eca0dc9c9c9f897dd4a181535b657790
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookstack.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 696f486cd90a..8c9a776c56f7 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -249,7 +249,7 @@ in {
           OIDC_NAME = "MyLogin";
           OIDC_DISPLAY_NAME_CLAIMS = "name";
           OIDC_CLIENT_ID = "bookstack";
-          OIDC_CLIENT_SECRET = {_secret = "/run/keys/oidc_secret"};
+          OIDC_CLIENT_SECRET = {_secret = "/run/keys/oidc_secret";};
           OIDC_ISSUER = "https://keycloak.example.com/auth/realms/My%20Realm";
           OIDC_ISSUER_DISCOVER = true;
         }
