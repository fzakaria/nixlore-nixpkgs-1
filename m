From: "Guillaume Nanty" <7790572+KongrooParadox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aquamarine: 0.5.1 -> 0.7.1
Date: Mon, 27 Jan 2025 21:32:10 +0000
Message-ID: <377413.patch.960e673a0b9b@nixpkgs.nixlore.dev>
In-Reply-To: <377413@nixpkgs.nixlore.dev>
References: <377413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377413/commits/960e673a0b9b70cce86b5db349853572559dce72
X-GitHub-Login: KongrooParadox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hyprwm/aquamarine/releases/tag/v0.7.1
---
 pkgs/by-name/aq/aquamarine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
index e5f44520c15d..188a82f69321 100644
--- a/pkgs/by-name/aq/aquamarine/package.nix
+++ b/pkgs/by-name/aq/aquamarine/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "aquamarine";
-  version = "0.5.1";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "aquamarine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Gxv1kTz5jEvIzmkF6XgsdKglL2jmjJOQdZ+hO9uVnlQ=";
+    hash = "sha256-NbJiiPFnmciji3JHpqF/L0SdMQXKXn+q3Q/D8RjF/ak=";
   };
 
   nativeBuildInputs = [
