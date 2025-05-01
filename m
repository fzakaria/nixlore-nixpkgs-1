From: "vodium-vastro" <50531169+vodium-vastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] technitium-dns-server: 13.2 -> 13.6
Date: Thu, 01 May 2025 18:32:33 +0000
Message-ID: <403387.patch.4d08a051889f@nixpkgs.nixlore.dev>
In-Reply-To: <403387@nixpkgs.nixlore.dev>
References: <403387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403387/commits/4d08a051889fb5a2216c507383c6b0022bcf4040
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested fix

Co-authored-by: Philip de Bruin <PhiliPdB@users.noreply.github.com>
---
 pkgs/by-name/te/technitium-dns-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index 0e16bb9a860b..cc4e589eb38e 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -9,7 +9,7 @@
 }:
 buildDotnetModule rec {
   pname = "technitium-dns-server";
-  version = "13.6";
+  version = "13.6.0";
 
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
