From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixup! pillow plugins
Date: Thu, 03 Jul 2025 15:38:29 +0000
Message-ID: <422127.patch.68603ea13ca7@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/68603ea13ca724d4ef70e7f13d9a14cb5cb0fd46
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 106cbde48cbf..0c191c80161c 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -129,6 +129,8 @@ python3Packages.buildPythonApplication rec {
   ]) ++ (optionalsEd "ac" [
     pyzmq
     pillow
+    pillow-heif
+    pillow-avif-plugin
   ]) ++ (optionalsEd "iv" [
     cffi
     magic
