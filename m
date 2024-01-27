From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] spotify-cli: use hash instead of sha256
Date: Sat, 27 Jan 2024 20:22:47 +0000
Message-ID: <284327.patch.d681c68c09fa@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/d681c68c09fa931c104f85761a8ede3532a741ef
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
index 13a1a572818e..ef47f5eee74b 100644
--- a/pkgs/by-name/sp/spotify-cli/package.nix
+++ b/pkgs/by-name/sp/spotify-cli/package.nix
@@ -8,7 +8,7 @@ buildPythonApplication rec {
     owner = "ledesmablt";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-25eMM63a/axgDXCXah+zxwgXyrFHEciGE97ya49r43c=";
+    hash = "sha256-25eMM63a/axgDXCXah+zxwgXyrFHEciGE97ya49r43c=";
   };
 
   propagatedBuildInputs = with python3Packages; [
