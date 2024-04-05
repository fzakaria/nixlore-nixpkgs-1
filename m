From: "not_leader" <73873702+not-leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] qpakman: fix formatting
Date: Fri, 05 Apr 2024 16:20:06 +0000
Message-ID: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/1a4ea448cc7b52ff861600faab448dfe929574f5
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/qp/qpakman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index aefc428ffaf3..1c5965a259ed 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
     cmake
     pkg-config
   ];
+
   buildInputs = [
     libpng
     zlib
