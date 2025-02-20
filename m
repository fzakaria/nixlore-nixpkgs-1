From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs(nixos-rebuild): fixed man page typo
Date: Thu, 20 Feb 2025 19:43:13 +0000
Message-ID: <383743.patch.8e3fd102f7a7@nixpkgs.nixlore.dev>
In-Reply-To: <383743@nixpkgs.nixlore.dev>
References: <383743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383743/commits/8e3fd102f7a7764000df000580e0c9eaf266a348
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
index 279c0003c83c..3e9936d30129 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
@@ -231,7 +231,7 @@ partition.
 .It Cm build-image
 Build a disk-image variant, pre-configured for the given platform/provider.
 Select a variant with the
-.Fl --image-variant
+.Fl -image-variant
 option or run without any options to get a list of available variants.
 
 .Bd -literal -offset indent
