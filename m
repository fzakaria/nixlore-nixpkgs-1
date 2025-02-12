From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/66] nixos/sourcehut: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:38 +0000
Message-ID: <381524.patch.ace884f3a883@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/ace884f3a8837560e0a0dd93aa58f38605c997ee
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index ebce033fd55c..e9178d153b9e 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -613,11 +613,11 @@ in
         };
         options."meta.sr.ht::billing" = {
           enabled = mkEnableOption "the billing system";
-          stripe-public-key = mkOptionNullOrStr "Public key for Stripe. Get your keys at https://dashboard.stripe.com/account/apikeys";
+          stripe-public-key = mkOptionNullOrStr "Public key for Stripe. Get your keys at <https://dashboard.stripe.com/account/apikeys>";
           stripe-secret-key =
             mkOptionNullOrStr ''
               An absolute file path (which should be outside the Nix-store)
-              to a secret key for Stripe. Get your keys at https://dashboard.stripe.com/account/apikeys
+              to a secret key for Stripe. Get your keys at <https://dashboard.stripe.com/account/apikeys>
             ''
             // {
               apply = mapNullable (s: "<" + toString s);
