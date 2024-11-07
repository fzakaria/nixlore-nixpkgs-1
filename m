From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] signal-desktop-(generic): add libpulseaudio to bui ldInputs
Date: Thu, 07 Nov 2024 18:59:50 +0000
Message-ID: <354295.patch.13a9721f53a4@nixpkgs.nixlore.dev>
In-Reply-To: <354295@nixpkgs.nixlore.dev>
References: <354295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354295/commits/13a9721f53a4e92ae5e74cb3a24ae3ca8379f198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 550ae7093ebe8d4863988c0c701d2e7b29bc622c)
---
 .../networking/instant-messengers/signal-desktop/generic.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index 2b60e2ae6b84..dd50e424be8a 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -156,6 +156,7 @@ stdenv.mkDerivation rec {
     libXrender
     libXtst
     libappindicator-gtk3
+    libpulseaudio
     libnotify
     libuuid
     mesa # for libgbm
