From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: add shellcheck-minimal
Date: Fri, 24 Jan 2025 08:05:45 +0000
Message-ID: <376329.patch.5b961c87be05@nixpkgs.nixlore.dev>
In-Reply-To: <376329@nixpkgs.nixlore.dev>
References: <376329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376329/commits/5b961c87be05a5815a66559bbfccfd4c496f788a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required after #375961
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 54224302e008..6be3346d9850 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -734,6 +734,7 @@ let
                 texinfo
                 unionfs-fuse
                 xorg.lndir
+                shellcheck-minimal
 
                 # add curl so that rather than seeing the test attempt to download
                 # curl's tarball, we see what it's trying to download
