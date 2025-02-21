From: "skal" <pascal.massimino@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] use pname, and add a version
Date: Fri, 21 Feb 2025 15:31:02 +0000
Message-ID: <383974.patch.e539d835029a@nixpkgs.nixlore.dev>
In-Reply-To: <383974@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974/commits/e539d835029a961c8f4251e619648f250ca4a3b3
X-GitHub-Login: skal-hs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per review's suggestion
---
 pkgs/by-name/op/openeb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
index 7e773ce7364a..e6ed709a2890 100644
--- a/pkgs/by-name/op/openeb/package.nix
+++ b/pkgs/by-name/op/openeb/package.nix
@@ -15,7 +15,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "openeb";
+  pname = "openeb";
+  version = "5.1.0-unstable-2025-02-19";
 
   src = fetchFromGitHub {
     owner = "prophesee-ai";
