From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] removed grep from buildInputs
Date: Wed, 09 Oct 2024 15:36:15 +0000
Message-ID: <347516.patch.eac968af1cf1@nixpkgs.nixlore.dev>
In-Reply-To: <347516@nixpkgs.nixlore.dev>
References: <347516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347516/commits/eac968af1cf1a553e7404932fb334fb8539de69e
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 291fe2d68f3c..cde0e87ae48b 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
       libuv
       libsolv
       libcouchbase
-      gnugrep
       darwin.apple_sdk.frameworks.IOKit
       darwin.apple_sdk.frameworks.PCSC
     ];
