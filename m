From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop: add teutat3s to maintainers
Date: Tue, 13 May 2025 06:59:47 +0000
Message-ID: <406687.patch.6e3737c23595@nixpkgs.nixlore.dev>
In-Reply-To: <406687@nixpkgs.nixlore.dev>
References: <406687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406687/commits/6e3737c2359515ae9f8bd81fee04967cb6d20de5
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 57b5baece03b..af2eadff2cf9 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -269,6 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optional withAppleEmojis unfree;
     maintainers = with lib.maintainers; [
       marcin-serwin
+      teutat3s
     ];
     mainProgram = "signal-desktop";
     platforms = [
