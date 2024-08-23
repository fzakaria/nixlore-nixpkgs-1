From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indicator-sound-switcher: 2.3.9 -> 2.3.10.1
Date: Fri, 23 Aug 2024 21:26:28 +0000
Message-ID: <336872.patch.3721cfdcafe8@nixpkgs.nixlore.dev>
In-Reply-To: <336872@nixpkgs.nixlore.dev>
References: <336872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336872/commits/3721cfdcafe8dabc8cf0115f69216cfd2c300466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/indicator-sound-switcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index 5b6cdf7e7904..cb8439305c68 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -14,13 +14,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "indicator-sound-switcher";
-  version = "2.3.9";
+  version = "2.3.10.1";
 
   src = fetchFromGitHub {
     owner = "yktoo";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-qJ1lg9A1aCM+/v/JbQAVpYGX25qA5ULqsM8k7uH1uvQ=";
+    sha256 = "sha256-Benhlhz81EgL6+pmjzyruKBOS6O7ce5PPmIIzk2Zong=";
   };
 
   postPatch = ''
