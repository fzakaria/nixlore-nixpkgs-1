From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: sentry-sdk -> sentry-sdk_2
Date: Thu, 16 Jan 2025 17:10:49 +0000
Message-ID: <374345.patch.5892745d1360@nixpkgs.nixlore.dev>
In-Reply-To: <374345@nixpkgs.nixlore.dev>
References: <374345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374345/commits/5892745d1360f0c5b72c720a600c059a6a61781c
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 1c6467ac1e4f..3f2bd69762aa 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -275,7 +275,7 @@ let
             pyyaml
             requests-oauthlib
             scim2-filter-parser
-            sentry-sdk
+            sentry-sdk_2
             service-identity
             setproctitle
             structlog
