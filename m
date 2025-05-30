From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/74] qgroundcontrol: add strictDeps and __structuredAttrs
Date: Fri, 30 May 2025 06:59:38 +0000
Message-ID: <412266.patch.bde5af4f43fe@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/bde5af4f43feb7da6bb3e80eba8550cfe99a1179
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 2191ae25f458..085e77331d38 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "qgroundcontrol";
   version = "5.1.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mavlink";
     repo = "qgroundcontrol";
