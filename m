From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graylog-plugins: add pname
Date: Wed, 27 Nov 2024 22:20:57 +0000
Message-ID: <359692.patch.3087e145ed6e@nixpkgs.nixlore.dev>
In-Reply-To: <359692@nixpkgs.nixlore.dev>
References: <359692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359692/commits/3087e145ed6e169dabd1df327992a01e72f165e0
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/plugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
index 3f5229549c8d..4e56c8690ef0 100644
--- a/pkgs/tools/misc/graylog/plugins.nix
+++ b/pkgs/tools/misc/graylog/plugins.nix
@@ -19,6 +19,7 @@ let
   }:
     stdenv.mkDerivation (a // {
       inherit installPhase;
+      pname = pluginName;
       dontUnpack = true;
       nativeBuildInputs = [ unzip ];
       meta = a.meta // {
