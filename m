From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] router: add CVE-2023-45812 to knownVulnerabilities
Date: Sun, 10 Dec 2023 13:31:40 +0000
Message-ID: <273344.patch.6e110b9b0577@nixpkgs.nixlore.dev>
In-Reply-To: <273344@nixpkgs.nixlore.dev>
References: <273344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273344/commits/6e110b9b0577475411dc2d061f857c20b809e42c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed972a40b2f3f8b2185f6ecfc7cad859e4d9550a)
---
 pkgs/servers/http/router/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
index b7b33c1d176c..01f1415d0af8 100644
--- a/pkgs/servers/http/router/default.nix
+++ b/pkgs/servers/http/router/default.nix
@@ -42,5 +42,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.apollographql.com/docs/router/";
     license = licenses.elastic20;
     maintainers = [ maintainers.bbigras ];
+    knownVulnerabilities = [ "CVE-2023-45812" ];
   };
 }
