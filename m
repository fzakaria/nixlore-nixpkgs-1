From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcgroup: 3.1 -> 3.2.0
Date: Tue, 15 Apr 2025 19:43:27 +0000
Message-ID: <398960.patch.ea36522f0640@nixpkgs.nixlore.dev>
In-Reply-To: <398960@nixpkgs.nixlore.dev>
References: <398960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398960/commits/ea36522f064056d0f199120e8f587aa812ef2820
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcgroup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
index a796c9f5b9f0..69f2238df1b8 100644
--- a/pkgs/by-name/li/libcgroup/package.nix
+++ b/pkgs/by-name/li/libcgroup/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libcgroup";
-  version = "3.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "libcgroup";
     repo = "libcgroup";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-CnejQcOyW3QzHuvsAdKe4M4XgmG9ufRaEBdO48+8ZqQ=";
+    hash = "sha256-kWW9ID/eYZH0O/Ge8pf3Cso4yu644R5EiQFYfZMcizs=";
   };
 
   nativeBuildInputs = [
