From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] macvim: replace reference to perl540 with perl
Date: Thu, 17 Oct 2024 14:07:43 +0000
Message-ID: <349288.patch.ff8287791852@nixpkgs.nixlore.dev>
In-Reply-To: <349288@nixpkgs.nixlore.dev>
References: <349288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349288/commits/ff828779185286fd467a54d87211d56cdd8443f7
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/macvim.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 2005eef7b6fe..983f033d795a 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -8,7 +8,7 @@
 , cscope
 , ruby_3_2
 , tcl
-, perl540
+, perl
 , luajit
 , darwin
 , libiconv
@@ -17,7 +17,6 @@
 
 # Try to match MacVim's documented script interface compatibility
 let
-  perl = perl540;
   # Ruby 3.2
   ruby = ruby_3_2;
 
