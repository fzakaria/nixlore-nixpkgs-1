From: "Tom" <51050533+Xiloe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix bun-linux-x64 hash
Date: Thu, 17 Apr 2025 07:59:23 +0000
Message-ID: <399411.patch.f69ae4816bc1@nixpkgs.nixlore.dev>
In-Reply-To: <399411@nixpkgs.nixlore.dev>
References: <399411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399411/commits/f69ae4816bc1b501460ad2c0c63ed0cc4a9b876e
X-GitHub-Login: Xiloe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index c6aaf3f04395..e138eb260848 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -98,7 +98,7 @@ stdenvNoCC.mkDerivation rec {
       };
       "x86_64-linux" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
-        hash = "sha256-S2L1mQSO8yCnYbrL7rcfh4T143O5dqnVOz7ngR8ZsAQ=";
+        hash = "sha256-aKFU/xvpaFG00ah8xRl/An74Crea+j1FhxUPrlw0w24=";
       };
     };
     updateScript = writeShellScript "update-bun" ''
