From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: missing comma
Date: Tue, 21 Jan 2025 05:06:24 +0000
Message-ID: <375430.patch.25ecf3dda78f@nixpkgs.nixlore.dev>
In-Reply-To: <375430@nixpkgs.nixlore.dev>
References: <375430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375430/commits/25ecf3dda78f16cef9c8dc980d6aae65cdc4e7d1
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
index a66f27892a1a..bd219998593c 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
@@ -500,7 +500,7 @@ Builder options:
 .Fl K Ns ,
 .Fl -fallback Ns ,
 .Fl I Ns ,
-.Fl -option Ns
+.Fl -option Ns ,
 .Fl -repair Ns ,
 .Fl -builders Ns ,
 .Fl -accept-flake-config Ns ,
