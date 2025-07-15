From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Update pkgs/by-name/xf/xfox/default.nix
Date: Tue, 15 Jul 2025 18:28:09 +0000
Message-ID: <425528.patch.4af1d0d40750@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/4af1d0d407500af882a5e35a875f26828b6ae513
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bloxx12 <charlie@charlieroot.dev>
---
 pkgs/by-name/xf/xfox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
index 4e3dc161a0d1..79ddc735d200 100644
--- a/pkgs/by-name/xf/xfox/default.nix
+++ b/pkgs/by-name/xf/xfox/default.nix
@@ -10,7 +10,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub rec {
     owner = "pxlman";
     repo = "xfox";
-    rev = "v1.0.0";
+    tag = "v${version}";
     sha256 = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
   };
   propagatedBuildInputs = [
