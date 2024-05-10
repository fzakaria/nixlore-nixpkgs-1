From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oterm: use current version of `typer`
Date: Fri, 10 May 2024 11:58:49 +0000
Message-ID: <310566.patch.9ce4d95fa726@nixpkgs.nixlore.dev>
In-Reply-To: <310566@nixpkgs.nixlore.dev>
References: <310566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310566/commits/9ce4d95fa726e7f7102c48853f35724df625de8d
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 75220b2f69dc..797ca5a05823 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -20,6 +20,7 @@ python3Packages.buildPythonApplication rec {
     "pillow"
     "httpx"
     "packaging"
+    "typer"
   ];
 
   propagatedBuildInputs = with python3Packages; [
