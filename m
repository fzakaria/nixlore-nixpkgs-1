From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: fix desktop icon
Date: Tue, 17 Dec 2024 04:23:24 +0000
Message-ID: <365780.patch.1ea74e68c802@nixpkgs.nixlore.dev>
In-Reply-To: <365780@nixpkgs.nixlore.dev>
References: <365780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365780/commits/1ea74e68c8024ac8a316164e2991c0a1dd99cf5f
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
