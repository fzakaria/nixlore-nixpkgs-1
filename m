From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: fix version
Date: Fri, 15 Mar 2024 10:33:18 +0000
Message-ID: <296121.patch.152a09ad19c7@nixpkgs.nixlore.dev>
In-Reply-To: <296121@nixpkgs.nixlore.dev>
References: <296121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296121/commits/152a09ad19c71fb048c3f9b222888046c586ab3f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
index 39d86c36a9de..4a72f665e250 100644
--- a/pkgs/servers/kanidm/default.nix
+++ b/pkgs/servers/kanidm/default.nix
@@ -19,7 +19,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "kanidm";
-  version = "1.1.0-rc.16";
+  version = "1.1.0-rc.16-unstable-2024-03-02";
 
   src = fetchFromGitHub {
     owner = pname;
