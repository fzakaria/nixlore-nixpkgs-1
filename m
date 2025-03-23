From: "Gergely Nagy" <me@gergo.csillger.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann_c_client: Update the license
Date: Sun, 23 Mar 2025 14:04:27 +0000
Message-ID: <392394.patch.e6c85fcea01a@nixpkgs.nixlore.dev>
In-Reply-To: <392394@nixpkgs.nixlore.dev>
References: <392394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392394/commits/e6c85fcea01a53e5f7cf2f29d3b2b87ebf6e52d7
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

riemann-c-client has switched from lgpl3+ to eupl12 with the 2.2.0
release, update meta.license accordingly.

Signed-off-by: Gergely Nagy <me@gergo.csillger.hu>
---
 pkgs/by-name/ri/riemann_c_client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/riemann_c_client/package.nix b/pkgs/by-name/ri/riemann_c_client/package.nix
index e4b2898d77ed..3933346a85ef 100644
--- a/pkgs/by-name/ri/riemann_c_client/package.nix
+++ b/pkgs/by-name/ri/riemann_c_client/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     homepage = "https://git.madhouse-project.org/algernon/riemann-c-client";
     description = "C client library for the Riemann monitoring system";
     mainProgram = "riemann-client";
-    license = licenses.lgpl3Plus;
+    license = licenses.eupl12;
     maintainers = with maintainers; [ pradeepchhetri ];
     platforms = platforms.linux;
   };
