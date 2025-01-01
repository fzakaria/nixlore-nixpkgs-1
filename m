From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: fix desktop icon
Date: Wed, 01 Jan 2025 10:34:50 +0000
Message-ID: <369919.patch.aeb13111910d@nixpkgs.nixlore.dev>
In-Reply-To: <369919@nixpkgs.nixlore.dev>
References: <369919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369919/commits/aeb13111910d29be65fb2e5ba7081f7d2bd15fc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ea74e68c8024ac8a316164e2991c0a1dd99cf5f)
---
 pkgs/by-name/to/tor-browser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 8803c3a05704..fb77c43d3066 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -199,6 +199,7 @@ lib.warnIf (useHardenedMalloc != null)
             "x-scheme-handler/http"
             "x-scheme-handler/https"
           ];
+          startupWMClass = "Tor Browser";
         })
       ];
 
