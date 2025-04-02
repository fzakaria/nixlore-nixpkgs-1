From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] envision: Add lz4 dependency
Date: Wed, 02 Apr 2025 22:27:14 +0000
Message-ID: <395611.patch.752cfca89c8c@nixpkgs.nixlore.dev>
In-Reply-To: <395611@nixpkgs.nixlore.dev>
References: <395611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395611/commits/752cfca89c8ca436ce79cd5f6a38c0c16a4062e3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue https://github.com/NixOS/nixpkgs/issues/378252#issuecomment-2641916362 describes, but apparently adding lz4 fixes it
---
 pkgs/by-name/en/envision/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 543ac343b31f..19a4fce1f80a 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -61,6 +61,7 @@ buildFHSEnv {
           gtest
           jq
           libepoxy
+          lz4
           lz4.dev
           tbb
           libxkbcommon
