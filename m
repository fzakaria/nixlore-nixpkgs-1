From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edid-decode: fetch sources over HTTPS
Date: Wed, 04 Sep 2024 13:09:53 +0000
Message-ID: <339539.patch.a71316fce978@nixpkgs.nixlore.dev>
In-Reply-To: <339539@nixpkgs.nixlore.dev>
References: <339539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339539/commits/a71316fce978bf483aeccea2723be4eda6fad2f3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git:// protocol is plain text.
---
 pkgs/tools/misc/edid-decode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/edid-decode/default.nix b/pkgs/tools/misc/edid-decode/default.nix
index 24c4266424a7..e80f6b18ca66 100644
--- a/pkgs/tools/misc/edid-decode/default.nix
+++ b/pkgs/tools/misc/edid-decode/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   ];
 
   src = fetchgit {
-    url = "git://linuxtv.org/edid-decode.git";
+    url = "https://git.linuxtv.org/edid-decode.git";
     rev = "3d635499e4aca3319f0796ba787213c981c5a770";
     hash = "sha256-bqzO39YM/3h9p37xaGJAw9xERgWOD+4yqO/XQiq/QqM=";
   };
