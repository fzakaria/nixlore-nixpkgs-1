From: "Anoop Hallur" <anoophallur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update uv version to 0.5.4
Date: Sun, 24 Nov 2024 16:08:54 +0000
Message-ID: <358751.patch.74dfe1ab8d36@nixpkgs.nixlore.dev>
In-Reply-To: <358751@nixpkgs.nixlore.dev>
References: <358751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358751/commits/74dfe1ab8d367ef3c0cc45e144b863b1c38c0708
X-GitHub-Login: anooprh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 2652cbbc3e89..65508876f259 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -12,7 +12,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "uv";
-  version = "0.4.30";
+  version = "0.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
