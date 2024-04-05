From: "not_leader" <73873702+Not-Leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] qpakman: add "unstable-" to package version
Date: Fri, 05 Apr 2024 16:19:57 +0000
Message-ID: <301876.patch.bbe2b6204b43@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/bbe2b6204b4380dae99b68d14e6711061aea1d5f
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpakman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 96d138fe0974..7d6796aac1de 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation {
   pname = "qpakman";
-  version = "2024-03-07";
+  version = "unstable-2024-03-07";
 
   src = fetchFromGitHub {
     owner = "fhomolka";
