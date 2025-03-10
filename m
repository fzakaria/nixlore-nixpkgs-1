From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] i3xrocks: init at 1.3.6-1
Date: Mon, 10 Mar 2025 08:54:17 +0000
Message-ID: <388629.patch.d8d5c742db7a@nixpkgs.nixlore.dev>
In-Reply-To: <388629@nixpkgs.nixlore.dev>
References: <388629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388629/commits/d8d5c742db7a71b2f6f48d2995d0e30791617c1e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3xrocks/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3xrocks/package.nix b/pkgs/by-name/i3/i3xrocks/package.nix
index e0dcee67e2e5..24a1126b924e 100644
--- a/pkgs/by-name/i3/i3xrocks/package.nix
+++ b/pkgs/by-name/i3/i3xrocks/package.nix
@@ -21,13 +21,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-qZWuYRwgSNVURxaZDzBU6yUcpIMUeGZg3HXlI8KzyX4=";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [
     autoconf
     automake
     pkg-config
     xcbutilxrm
     xcbutil
-    autoreconfHook
   ];
 
   meta = {
