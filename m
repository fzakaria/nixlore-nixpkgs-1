From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitty: add matplotlib dependency to rebuild the documentation
Date: Thu, 31 Oct 2024 09:18:50 +0000
Message-ID: <352571.patch.f79acd97b303@nixpkgs.nixlore.dev>
In-Reply-To: <352571@nixpkgs.nixlore.dev>
References: <352571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352571/commits/f79acd97b30325cd296156880687c29cd8d97dd8
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/kitty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index 508741039297..1add6434c847 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -55,6 +55,7 @@ buildPythonApplication rec {
     simde
     lcms2
     librsync
+    matplotlib
     openssl.dev
     xxHash
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
