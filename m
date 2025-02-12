From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/66] nixos/dependency-track: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:18 +0000
Message-ID: <381524.patch.96faef499116@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/96faef499116e8541a785ea77389f78d66c9daf4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/dependency-track.nix     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
index ba3dbee97288..b1b22f14d134 100644
--- a/nixos/modules/services/web-apps/dependency-track.nix
+++ b/nixos/modules/services/web-apps/dependency-track.nix
@@ -194,7 +194,7 @@ in
         default = "openid profile email";
         description = ''
           Defines the scopes to request for OpenID Connect.
-          See also: https://openid.net/specs/openid-connect-basic-1_0.html#Scopes
+          See also: <https://openid.net/specs/openid-connect-basic-1_0.html#Scopes>
         '';
       };
       flow = lib.mkOption {
@@ -209,8 +209,8 @@ in
           Usage of the implicit flow is strongly discouraged, but may be necessary when
           the IdP of choice does not support the Code+PKCE flow.
           See also:
-            - https://oauth.net/2/grant-types/implicit/
-            - https://oauth.net/2/pkce/
+            - <https://oauth.net/2/grant-types/implicit/>
+            - <https://oauth.net/2/pkce/>
         '';
       };
       loginButtonText = lib.mkOption {
@@ -218,7 +218,7 @@ in
         default = "Login with OpenID Connect";
         description = ''
           Defines the scopes to request for OpenID Connect.
-          See also: https://openid.net/specs/openid-connect-basic-1_0.html#Scopes
+          See also: <https://openid.net/specs/openid-connect-basic-1_0.html#Scopes>
         '';
       };
       usernameClaim = lib.mkOption {
@@ -228,7 +228,7 @@ in
         description = ''
           Defines the name of the claim that contains the username in the provider's userinfo endpoint.
           Common claims are "name", "username", "preferred_username" or "nickname".
-          See also: https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse
+          See also: <https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse>
         '';
       };
       userProvisioning = lib.mkOption {
@@ -426,8 +426,8 @@ in
               Defines the issuer URL to be used for OpenID Connect.
               This issuer MUST support provider configuration via the /.well-known/openid-configuration endpoint.
               See also:
-              - https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderMetadata
-              - https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderConfig
+              - <https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderMetadata>
+              - <https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderConfig>
             '';
           };
           "alpine.oidc.username.claim" = lib.mkOption {
@@ -437,7 +437,7 @@ in
             description = ''
               Defines the name of the claim that contains the username in the provider's userinfo endpoint.
               Common claims are "name", "username", "preferred_username" or "nickname".
-              See also: https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse
+              See also: <https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse>
             '';
           };
           "alpine.oidc.user.provisioning" = lib.mkOption {
@@ -495,7 +495,7 @@ in
         };
       };
       default = { };
-      description = "See https://docs.dependencytrack.org/getting-started/configuration/#default-configuration for possible options";
+      description = "See <https://docs.dependencytrack.org/getting-started/configuration/#default-configuration> for possible options";
     };
   };
 
