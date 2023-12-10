From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] router: add CVE-2023-45812 to knownVulnerabilities
Date: Sun, 10 Dec 2023 13:31:27 +0000
Message-ID: <273343.patch.54dc8e9dbfbd@nixpkgs.nixlore.dev>
In-Reply-To: <273343@nixpkgs.nixlore.dev>
References: <273343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273343/commits/54dc8e9dbfbd6166c7b3ac2ec30070068645afa8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed972a40b2f3f8b2185f6ecfc7cad859e4d9550a)
---
 pkgs/servers/http/router/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
index 4ce676c1099b..d88a2e4a25fa 100644
--- a/pkgs/servers/http/router/default.nix
+++ b/pkgs/servers/http/router/default.nix
@@ -42,5 +42,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.apollographql.com/docs/router/";
     license = licenses.elastic;
     maintainers = [ maintainers.bbigras ];
+    knownVulnerabilities = [ "CVE-2023-45812" ];
   };
 }
