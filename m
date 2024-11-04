From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iverilog: Update homepage link
Date: Mon, 04 Nov 2024 10:41:31 +0000
Message-ID: <353626.patch.8b274c8054e5@nixpkgs.nixlore.dev>
In-Reply-To: <353626@nixpkgs.nixlore.dev>
References: <353626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353626/commits/8b274c8054e5f56c839f6efc6dbf38bc4074fdf0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/iv/iverilog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index 3dbbd8056dd3..995eb32a5f9e 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Icarus Verilog compiler";
-    homepage    = "http://iverilog.icarus.com/";  # https does not work
+    homepage    = "https://steveicarus.github.io/iverilog";
     license     = with licenses; [ gpl2Plus lgpl21Plus ];
     maintainers = with maintainers; [ thoughtpolice ];
     platforms   = platforms.all;
