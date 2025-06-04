From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] telegram-desktop: add a note to remove lib{avif,heif,jxl} next release
Date: Wed, 04 Jun 2025 21:36:49 +0000
Message-ID: <414062.patch.2d4fc12f1e89@nixpkgs.nixlore.dev>
In-Reply-To: <414062@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062/commits/2d4fc12f1e8995400fc073edd37bbc45942b76e0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index e0d56e3c037e..4159be1e1092 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -105,6 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
       # even though the last 3 dependencies are already in `kimageformats`,
       # because of a logic error in the cmake files, in td 5.15.{1,2} it
       # doesn't link when you don't add them explicitly
+      #
+      # this has been fixed
+      # (https://github.com/desktop-app/cmake_helpers/pull/413), remove next
+      # release
       kimageformats
       libavif
       libheif
