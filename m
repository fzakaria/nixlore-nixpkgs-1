From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:25 +0000
Message-ID: <380024.patch.2c132b9b3cb8@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/2c132b9b3cb8f377f88c910b6a4d73697ee10e67
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilia/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
index 3aea08394844..364269ecd4d7 100644
--- a/pkgs/by-name/il/ilia/package.nix
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -22,7 +22,6 @@
 stdenv.mkDerivation {
   pname = "ilia";
   version = "3.1";
-  
   src = fetchFromGitHub {
     owner = "regolith-linux";
     repo = "ilia";
