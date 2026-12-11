From: "Gavin Phratsachack" <37220586+gncnpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iis-honeypot: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:35:58 +0000
Message-ID: <600976.patch.01856284eaea@nixpkgs.nixlore.dev>
In-Reply-To: <600976@nixpkgs.nixlore.dev>
References: <600976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600976/commits/01856284eaeac890c499a9d05c487d43c4379642
X-GitHub-Login: gncnpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iis-honeypot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ii/iis-honeypot/package.nix b/pkgs/by-name/ii/iis-honeypot/package.nix
index c37cb1fb60b0..7a9ded3d5b5a 100644
--- a/pkgs/by-name/ii/iis-honeypot/package.nix
+++ b/pkgs/by-name/ii/iis-honeypot/package.nix
@@ -15,6 +15,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-XTkrNk2lwDwHFMjhWfron80nRxIn5XSEIjz570o81Fg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   dontBuild = true;
