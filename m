From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anubis: add ryand56 as maintainer
Date: Fri, 02 May 2025 18:12:44 +0000
Message-ID: <403703.patch.85d12b5a1617@nixpkgs.nixlore.dev>
In-Reply-To: <403703@nixpkgs.nixlore.dev>
References: <403703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403703/commits/85d12b5a16171e81611ca6114f9c8446c2914886
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a39e0209fe24da20a6f47af42e9748e44878a00)
---
 pkgs/by-name/an/anubis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index c80ec3907cb5..3b9f3d8ff52b 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -88,6 +88,7 @@ buildGo124Module rec {
     maintainers = with lib.maintainers; [
       knightpp
       soopyc
+      ryand56
     ];
     mainProgram = "anubis";
   };
