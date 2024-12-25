From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hugo: prefer tag rather than rev for fetchFromGitHub
Date: Wed, 25 Dec 2024 06:41:31 +0000
Message-ID: <368072.patch.62ab50567815@nixpkgs.nixlore.dev>
In-Reply-To: <368072@nixpkgs.nixlore.dev>
References: <368072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368072/commits/62ab505678153cb798714cb80566f38e20622b4c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced in 7822cb34f86bcdd0b9f31f2955062216857a6757
---
 pkgs/by-name/hu/hugo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 5d4bff4798eb..e0d40ac4f492 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-bUqLVM1jQ6LVsnDIP2NanmmEFe3mDUt446kH9I0aZQI=";
   };
 
