From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stack-client: remove trailing whitespace
Date: Tue, 11 Feb 2025 20:28:12 +0000
Message-ID: <381270.patch.a3e06679262c@nixpkgs.nixlore.dev>
In-Reply-To: <381270@nixpkgs.nixlore.dev>
References: <381270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381270/commits/a3e06679262c4b92d1d4bf38c0534affc7a7e0c6
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/stack-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/stack-client/default.nix b/pkgs/applications/networking/stack-client/default.nix
index 44d91cb443e5..44c4e29a3f07 100644
--- a/pkgs/applications/networking/stack-client/default.nix
+++ b/pkgs/applications/networking/stack-client/default.nix
@@ -28,7 +28,7 @@ src = fetchFromGitHub {
 
 preConfigure = "cd client";
 
-nativeBuildInputs = [ 
+nativeBuildInputs = [
     cmake
     pkg-config
     qt6.wrapQtAppsHook
