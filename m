From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs/shells/zsh/zsh-nix-shell/default.nix: improve description
Date: Fri, 11 Oct 2024 14:40:15 +0000
Message-ID: <347938.patch.1c44e546e25b@nixpkgs.nixlore.dev>
In-Reply-To: <347938@nixpkgs.nixlore.dev>
References: <347938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347938/commits/1c44e546e25bf4f45204cdb1d4df2a9a9da03630
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/shells/zsh/zsh-nix-shell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-nix-shell/default.nix b/pkgs/shells/zsh/zsh-nix-shell/default.nix
index aa2fffd63c37..2fd72219f22f 100644
--- a/pkgs/shells/zsh/zsh-nix-shell/default.nix
+++ b/pkgs/shells/zsh/zsh-nix-shell/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "zsh plugin that lets you use Zsh in nix-shell shell";
+    description = "Plugin that lets you use zsh in nix-shell shell";
     homepage = "https://github.com/chisui/zsh-nix-shell";
     license = licenses.bsd3;
     platforms = platforms.unix;
