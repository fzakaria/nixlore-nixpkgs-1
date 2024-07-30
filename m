From: "Jeroen Wijenbergh" <jeroenwijenbergh@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eduvpn-client: 4.3.1 -> 4.4.0
Date: Tue, 30 Jul 2024 08:57:13 +0000
Message-ID: <331047.patch.52bb7f5c579f@nixpkgs.nixlore.dev>
In-Reply-To: <331047@nixpkgs.nixlore.dev>
References: <331047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331047/commits/52bb7f5c579fbcb6e879db9f6df78e905c62b76c
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 3211636b8440..d5313bdeff00 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -12,12 +12,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eduvpn-client";
-  version = "4.3.1";
+  version = "4.4.0";
   format = "pyproject";
 
   src = fetchurl {
     url = "https://github.com/eduvpn/python-${pname}/releases/download/${version}/python-${pname}-${version}.tar.xz";
-    hash = "sha256-8k5ZbbN2OvoFFq0nn+fftQfQJbGhb2MEvZNokMXegr0=";
+    hash = "sha256-IHRIjryAIeGcFqz5BMWsE0/gClaSmnwWhjc1f1c69vk=";
   };
 
   nativeBuildInputs = [
