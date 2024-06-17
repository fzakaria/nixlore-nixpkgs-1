From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] v8: mark vulnerable
Date: Mon, 17 Jun 2024 08:15:43 +0000
Message-ID: <320479.patch.64407f3fabad@nixpkgs.nixlore.dev>
In-Reply-To: <320479@nixpkgs.nixlore.dev>
References: <320479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320479/commits/64407f3fabad474871b2bfa7daa63b6e0ce7fd47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v8 package has not been updated for 3 years.

(cherry picked from commit bea2f0a2eaed6e0d7e139c5d5e55095843cc875f)
---
 pkgs/development/libraries/v8/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index 0eb3bda4286d..51903e486b4f 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -190,5 +190,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ proglodyte matthewbauer ];
     platforms = platforms.unix;
     license = licenses.bsd3;
+    knownVulnerabilities = [ "Severely outdated with multiple publicly known vulnerabilities" ];
   };
 }
