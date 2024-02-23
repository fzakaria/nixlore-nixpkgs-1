From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] wip
Date: Fri, 23 Feb 2024 08:34:45 +0000
Message-ID: <290808.patch.c68ad87ad170@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/c68ad87ad17046a94fc409e58023428916dbc13c
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 802d295470b9..7d9adebb656a 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -64,6 +64,8 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
                         darwin.apple_sdk.frameworks.Foundation
                         darwin.apple_sdk.frameworks.Cocoa
                         darwin.apple_sdk.frameworks.Kerberos
+                        darwin.apple_sdk.frameworks.JavaRuntimeSupport
+                        darwin.apple_sdk.frameworks.JavaVM
                         iconv
                         xnu
                       ];
