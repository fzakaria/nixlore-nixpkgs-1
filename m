From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/wa/walker/package.nix
Date: Fri, 15 Mar 2024 14:37:32 +0000
Message-ID: <296165.patch.7aa9e6eb7a40@nixpkgs.nixlore.dev>
In-Reply-To: <296165@nixpkgs.nixlore.dev>
References: <296165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296165/commits/7aa9e6eb7a400a846f50fb377fa67196152da052
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 7f2eabf8256f..ef44ef93461b 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   gobject-introspection,
-  wrapGAppsHook,
+  wrapGAppsHook4,
   gtk4,
   gtk4-layer-shell,
 }:
