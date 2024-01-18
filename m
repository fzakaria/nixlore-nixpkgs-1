From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: 3.119.3 -> 3.120.6
Date: Thu, 18 Jan 2024 09:28:58 +0000
Message-ID: <281737.patch.9ca2eb8d2013@nixpkgs.nixlore.dev>
In-Reply-To: <281737@nixpkgs.nixlore.dev>
References: <281737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281737/commits/9ca2eb8d20134f62683a9971375ff7c92eb081c7
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/tutanota-desktop/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
index 7f83f9dc7d9d..bda6c07f6297 100644
--- a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
+++ b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
@@ -3,12 +3,12 @@ electron, libsecret }:
 
 stdenv.mkDerivation rec {
   pname = "tutanota-desktop";
-  version = "3.119.3";
+  version = "3.120.6";
 
   src = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/${pname}-${version}-unpacked-linux.tar.gz";
     name = "tutanota-desktop-${version}.tar.gz";
-    hash = "sha256-TdjvU12nh1sTfGTdBn+7dbEunaF38YjDvceEns4iRbA=";
+    hash = "sha256-J4qaPQJbLN6pMcsHPEsIVE84Co6OfvVphRRMomex8Yw=";
   };
 
   nativeBuildInputs = [
