From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] xfox: use hash instead of sha256
Date: Tue, 15 Jul 2025 18:28:16 +0000
Message-ID: <425528.patch.982fa6251cba@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/982fa6251cbadf1d01e90a45f9a68bb768a99d2d
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/xf/xfox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index 9698c503cf2f..5ef66e8ed2cd 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pxlman";
     repo = "xfox";
     tag = "v${version}";
-    sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
+    hash = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
   };
   propagatedBuildInputs = [
     python3Packages.evdev
