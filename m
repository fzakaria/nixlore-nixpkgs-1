From: "Jeremy Wall" <jeremy@marzhillstudios.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman: v4.9.3 -> v5.0.0
Date: Tue, 26 Mar 2024 20:41:55 +0000
Message-ID: <299302.patch.eef4cadc9bff@nixpkgs.nixlore.dev>
In-Reply-To: <299302@nixpkgs.nixlore.dev>
References: <299302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299302/commits/eef4cadc9bff3b0bc356fd48d3fa4d0f4c071428
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update podman sources to v5.0.0 tag.

Release notes: https://github.com/containers/podman/releases/tag/v5.0.0
---
 pkgs/applications/virtualization/podman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index b3ea9bd94a92..d56da3806735 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -62,13 +62,13 @@ let
 in
 buildGoModule rec {
   pname = "podman";
-  version = "4.9.3";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     rev = "v${version}";
-    hash = "sha256-PdAXcXtc/Jl3ttWWB6TciiOwWescJ51Glhf2ZhOw550=";
+    hash = "sha256-wJXpLH/Mtg3P7osNtw1bDRU0i67C+tlV4VrzV0GoJTw=";
   };
 
   patches = [
