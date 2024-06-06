From: "dtzitzon" <dtzitzon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update git version
Date: Thu, 06 Jun 2024 15:20:45 +0000
Message-ID: <317776.patch.44c814f71e62@nixpkgs.nixlore.dev>
In-Reply-To: <317776@nixpkgs.nixlore.dev>
References: <317776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317776/commits/44c814f71e62c137b040a705554116d8389ab8de
X-GitHub-Login: dtzitzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 375908863a2a..2ed1d5602f0f 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -29,7 +29,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.44.1";
+  version = "2.45.2";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
