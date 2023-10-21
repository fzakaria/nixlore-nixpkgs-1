From: "Codedoes" <codedoes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated bruno to v0.26.0
Date: Sat, 21 Oct 2023 04:03:04 +0000
Message-ID: <262453.patch.60f4b38abc0e@nixpkgs.nixlore.dev>
In-Reply-To: <262453@nixpkgs.nixlore.dev>
References: <262453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262453/commits/60f4b38abc0e7e8616d12b63f9a8339b20ef29d8
X-GitHub-Login: CodeDoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 4dfa1375ef7a..01303ed7484f 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bruno";
-  version = "0.17.0";
+  version = "0.26.0";
 
   src = fetchurl {
     url = "https://github.com/usebruno/bruno/releases/download/v${version}/bruno_${version}_amd64_linux.deb";
-    hash = "sha256-4FF9SEgWuIPQSarOBTaEvgdgRTkR1caRYr/bjfFmTLE=";
+    hash = "sha256-BFjxqNmcfUVEW1f5pahK1vMwVF+1Gk9fbQ9F1Eh0Ip4=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook dpkg wrapGAppsHook ];
