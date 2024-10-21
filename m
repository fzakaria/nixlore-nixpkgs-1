From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] authentik: remove coreapi dependency
Date: Mon, 21 Oct 2024 07:38:17 +0000
Message-ID: <350172.patch.5c383e029c39@nixpkgs.nixlore.dev>
In-Reply-To: <350172@nixpkgs.nixlore.dev>
References: <350172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350172/commits/5c383e029c390bdd17b1c35e11987321bb362bc8
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No mentions of it in upstream Python files:
https://github.com/search?q=repo%3Agoauthentik%2Fauthentik%20coreapi&type=code
---
 pkgs/by-name/au/authentik/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index ed1da779fb23..e96571f4f1cf 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -144,7 +144,6 @@ let
           pytest7CheckHook
 
           # optional tests
-          coreapi
           django-guardian
           pyyaml
           uritemplate
