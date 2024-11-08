From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] csharprepl: format with `nixfmt-rfc-style`
Date: Fri, 08 Nov 2024 17:43:32 +0000
Message-ID: <354549.patch.7edaf495a77c@nixpkgs.nixlore.dev>
In-Reply-To: <354549@nixpkgs.nixlore.dev>
References: <354549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354549/commits/7edaf495a77c42f9837a3890f3f8e7649dc2dee0
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharprepl/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
index 5b7e8f2d7c93..38eff7c7add8 100644
--- a/pkgs/by-name/cs/csharprepl/package.nix
+++ b/pkgs/by-name/cs/csharprepl/package.nix
@@ -1,4 +1,8 @@
-{ buildDotnetGlobalTool, dotnetCorePackages, lib }:
+{
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+  lib,
+}:
 
 buildDotnetGlobalTool {
   pname = "csharprepl";
