From: "not_leader" <73873702+not-leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] qpakman: replace sha256 with hash
Date: Fri, 05 Apr 2024 16:20:00 +0000
Message-ID: <301876.patch.2076cfb3cf2c@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/2076cfb3cf2cb6991552316d6d104693b95e083d
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jchv <john@jchw.io>
---
 pkgs/by-name/qp/qpakman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 979ae669134b..e1ee4f63409a 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "fhomolka";
     repo = "qpakman";
     rev = "5a76df23c11f4da619448c60a1a2ba35c316ec2b";
-    sha256 = "sha256-DzP1PTzXRn8mKnPzMpxXnN9ZvFPMWWuVedll+FjFcj4=";
+    hash = "sha256-DzP1PTzXRn8mKnPzMpxXnN9ZvFPMWWuVedll+FjFcj4=";
   };
 
   nativeBuildInputs = [
