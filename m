From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/virtualization/open-vm-tools/default.nix
Date: Tue, 31 Oct 2023 15:14:09 +0000
Message-ID: <264603.patch.92aa080fccba@nixpkgs.nixlore.dev>
In-Reply-To: <264603@nixpkgs.nixlore.dev>
References: <264603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264603/commits/92aa080fccbaf302b247b66ebc5bf935ee1894bc
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 66470cd70077..d1e701247588 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     })
 
     (fetchpatch {
-      name = "CVE-2023-34059";
+      name = "CVE-2023-34059.patch";
       url = "https://raw.githubusercontent.com/vmware/open-vm-tools/CVE-2023-34059.patch/CVE-2023-34059.patch";
       hash = "sha256-RMQh1DyVdNlHbhUb9oGGUX0a2r6fUWN5urr0HlMlm2c=";
       stripLen = 1;
