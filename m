From: "lilly" <li@lly.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nm-file-secret-agent: v1.0.1 -> v1.1.0
Date: Mon, 14 Apr 2025 17:03:06 +0000
Message-ID: <398616.patch.3938ce72da3f@nixpkgs.nixlore.dev>
In-Reply-To: <398616@nixpkgs.nixlore.dev>
References: <398616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398616/commits/3938ce72da3ff10d0ceebc425feb7c97a30ccc43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5df6dfcd3057ef7e7c494d4b041dc5d7f545602f)
---
 pkgs/by-name/nm/nm-file-secret-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
index ac4993ad9af1..e3f448c3dad8 100644
--- a/pkgs/by-name/nm/nm-file-secret-agent/package.nix
+++ b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   name = "nm-file-secret-agent";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "lilioid";
     repo = "nm-file-secret-agent";
     rev = "v${version}";
-    hash = "sha256-xQWgNxrbpHOfnKXa57cV1F3JmtJcvQsqUfgwfWg5Ni4=";
+    hash = "sha256-FZef9qMJeQkoLvCHcsGMqr0riC98WVXntQtbt76Iev4=";
   };
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Q2RQ6pWYKOr/6nD7PLpTonVldOfyUu2lvwNRAc8zkLg=";
+  cargoHash = "sha256-HYyL0r9YrDL22uQdypJQ7Xep9Uqt4b16bhl0D9kRByU=";
   buildInputs = [ dbus ];
   nativeBuildInputs = [ pkg-config ];
 
