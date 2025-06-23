From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avrdude: 8.0 -> 8.1
Date: Mon, 23 Jun 2025 15:17:43 +0000
Message-ID: <419295.patch.7a8e0fa859e9@nixpkgs.nixlore.dev>
In-Reply-To: <419295@nixpkgs.nixlore.dev>
References: <419295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419295/commits/7a8e0fa859e94fa5a6cc516728df5b930a651b46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avrdude/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avrdude/package.nix b/pkgs/by-name/av/avrdude/package.nix
index ffa722674445..30227818dd69 100644
--- a/pkgs/by-name/av/avrdude/package.nix
+++ b/pkgs/by-name/av/avrdude/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avrdude";
-  version = "8.0";
+  version = "8.1";
 
   src = fetchFromGitHub {
     owner = "avrdudes";
     repo = "avrdude";
     rev = "v${finalAttrs.version}";
-    sha256 = "w58HVCvKuWpGJwllupbj7ndeq4iE9LPs/IjFSUN0DOU=";
+    sha256 = "sha256-i1q0NQKVd/wiOm1Amop3hW+FWuefFOQCCivuEtEH38k=";
   };
 
   nativeBuildInputs =
