From: "Albert Ilagan" <me@albertilagan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heimdall-proxy: init at 0.15.5
Date: Thu, 27 Feb 2025 08:16:11 +0000
Message-ID: <385501.patch.76bebdf18ffd@nixpkgs.nixlore.dev>
In-Reply-To: <385501@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501/commits/76bebdf18ffd0f02c6a59947bc241322ac9cfdd6
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-proxy/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
index e2dccadcdf88..774008723724 100644
--- a/pkgs/by-name/he/heimdall-proxy/package.nix
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -7,9 +7,10 @@ let
   version = "0.15.5";
 in
 buildGoModule {
+  pname = "heimdall-proxy";
+
   inherit version;
 
-  pname = "heimdall-proxy";
   src = fetchFromGitHub {
     owner = "dadrus";
     repo = "heimdall";
