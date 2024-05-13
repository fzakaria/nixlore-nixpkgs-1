From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] felix-fm: 2.12.1 -> 2.3.0
Date: Mon, 13 May 2024 04:58:53 +0000
Message-ID: <311265.patch.2075b21a2040@nixpkgs.nixlore.dev>
In-Reply-To: <311265@nixpkgs.nixlore.dev>
References: <311265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311265/commits/2075b21a204086b87b952a990622fbb622349e11
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/felix-fm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/file-managers/felix-fm/default.nix b/pkgs/applications/file-managers/felix-fm/default.nix
index f34be93fc3ca..8cb4f52c8761 100644
--- a/pkgs/applications/file-managers/felix-fm/default.nix
+++ b/pkgs/applications/file-managers/felix-fm/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "felix";
-  version = "2.12.1";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "kyoheiu";
     repo = "felix";
     rev = "v${version}";
-    hash = "sha256-M+auLJeD5rDk5LJfTBg9asZ3J4DHsZG4UGRhXdZZVkc=";
+    hash = "sha256-7KuL3YkKhjcZSMSipbNITaA9/MGo54f3lz3fVOgy52s=";
   };
 
-  cargoHash = "sha256-GzaBaaGjBCz+xd1bpU2cebQvg5DO0qipHwhOerbq+ow=";
+  cargoHash = "sha256-txxtbfPwQAgsZSd/4dhOq3A4NuErqLiTsDqx5HK093w=";
 
   nativeBuildInputs = [ pkg-config ];
 
