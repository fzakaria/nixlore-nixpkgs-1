From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matomo_5: 5.1.0 -> 5.1.1
Date: Tue, 30 Jul 2024 07:32:27 +0000
Message-ID: <331030.patch.ed48acbc06b1@nixpkgs.nixlore.dev>
In-Reply-To: <331030@nixpkgs.nixlore.dev>
References: <331030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331030/commits/ed48acbc06b1c71063b665c8ac5e3d2b690d4b4f
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/matomo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index d90a6122ed58..989d96df645c 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -7,8 +7,8 @@ let
       hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
     };
     matomo_5 = {
-      version = "5.1.0";
-      hash = "sha256-AVfuqVdsEFL2up/8FCxAPlfmOXl+KSGwzCNrkPssoho=";
+      version = "5.1.1";
+      hash = "sha256-xi6R9O/pOxBgga6+wwqziwDKK7Q1Ispldvxg+0mpdeQ=";
     };
     matomo-beta = {
       version = "5.0.0";
