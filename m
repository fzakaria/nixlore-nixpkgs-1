From: "Tobias Stenzel" <ts@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matomo: 4.16.0 -> 4.16.1
Date: Mon, 26 Feb 2024 18:45:18 +0000
Message-ID: <291636.patch.a7dbd54c8651@nixpkgs.nixlore.dev>
In-Reply-To: <291636@nixpkgs.nixlore.dev>
References: <291636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291636/commits/a7dbd54c865170d13d91e8ef5e3527b1571d3e8a
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://matomo.org/changelog/matomo-4-16-1/

(cherry picked from commit 744013228595ac1174a1fae196428ec9deb656c1)
---
 pkgs/servers/web-apps/matomo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 6d0429f479fa..47608beeffff 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -3,8 +3,8 @@
 let
   versions = {
     matomo = {
-      version = "4.16.0";
-      hash = "sha256-OFZT4195WTWw2XNAyGiNixW6hSNKC3IyBpa5kM9PCVk=";
+      version = "4.16.1";
+      hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
     };
     matomo_5 = {
       version = "5.0.2";
