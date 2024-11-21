From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: 1.3 is EOL
Date: Thu, 21 Nov 2024 01:42:59 +0000
Message-ID: <357739.patch.5c1275370e55@nixpkgs.nixlore.dev>
In-Reply-To: <357739@nixpkgs.nixlore.dev>
References: <357739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357739/commits/5c1275370e552e9b62de28846b100f5e6f0b0da6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 13a20f05e70b..0286408dc953 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -107,6 +107,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/kanidm/kanidm/releases/tag/v${version}";
     description = "A simple, secure and fast identity management platform";
     homepage = "https://github.com/kanidm/kanidm";
+    knownVulnerabilities = [ "kanidm 1.3.x has reached EOL as of 2024-12-01. In order to upgrade to kanidm 1.4, you will need to upgrade to NixOS 24.11. Before doing so make sure you run the upgrade check and remediate any deprecations. See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html" ];
     license = licenses.mpl20;
     platforms = platforms.linux;
     maintainers = with maintainers; [ adamcstephens erictapen Flakebi ];
