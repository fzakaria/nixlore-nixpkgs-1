From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] release-python.nix: update remarshal reference for pkgs.formats.yaml
Date: Mon, 27 Jan 2025 09:03:19 +0000
Message-ID: <377253.patch.0fad395f7e4a@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/0fad395f7e4ac5682af3966803130c81a77c56c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 161a6ddb68c3..06f235b3606c 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -57,7 +57,7 @@ let
       meta.description = "Release-critical packages from the python package sets";
       constituents = [
         jobs.nixos-render-docs.x86_64-linux # Used in nixos manual
-        jobs.remarshal.x86_64-linux # Used in pkgs.formats helper
+        jobs.remarshal_0_17.x86_64-linux # Used in pkgs.formats.yaml_1_1
         jobs.python312Packages.afdko.x86_64-linux # Used in noto-fonts-color-emoji
         jobs.python312Packages.buildcatrust.x86_64-linux # Used in pkgs.cacert
         jobs.python312Packages.colorama.x86_64-linux # Used in nixos test-driver
