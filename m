From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.connections: fixed build
Date: Sun, 10 Mar 2024 20:09:18 +0000
Message-ID: <294806.patch.5bd2dfeeb521@nixpkgs.nixlore.dev>
In-Reply-To: <294806@nixpkgs.nixlore.dev>
References: <294806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294806/commits/5bd2dfeeb52163743757da672d1e23feb89de82c
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2082dff7a3a5..3cab051495bd 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -877,6 +877,7 @@ let
     "aroma_cn"
     "aroma_core"
     "csodata"
+    "connections"
     "DiceView"
     "MSnID"
     "OmnipathR"
