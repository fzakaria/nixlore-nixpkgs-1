From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librewolf: add grimmauld to maintainers
Date: Wed, 28 May 2025 23:42:34 +0000
Message-ID: <411920.patch.a287eef0193e@nixpkgs.nixlore.dev>
In-Reply-To: <411920@nixpkgs.nixlore.dev>
References: <411920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411920/commits/a287eef0193e51a12af3b844dbb78961af81d1e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bdc6727c45cb5505ad9a714190e8105b1938d96)
---
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index faa515cfcdcb..683c3b7fa4e8 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -32,6 +32,7 @@ in
       squalus
       dwrege
       fpletz
+      grimmauld
     ];
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
