From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shellhub-agent: 0.12.5 -> 0.13.3
Date: Sun, 12 Nov 2023 21:19:38 +0000
Message-ID: <267102.patch.eae002a646b8@nixpkgs.nixlore.dev>
In-Reply-To: <267102@nixpkgs.nixlore.dev>
References: <267102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267102/commits/eae002a646b860a8c987b2dd28d3dbc404cea041
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/shellhub-agent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
index cfb35e526806..011694e3944a 100644
--- a/pkgs/applications/networking/shellhub-agent/default.nix
+++ b/pkgs/applications/networking/shellhub-agent/default.nix
@@ -11,18 +11,18 @@
 
 buildGoModule rec {
   pname = "shellhub-agent";
-  version = "0.12.5";
+  version = "0.13.3";
 
   src = fetchFromGitHub {
     owner = "shellhub-io";
     repo = "shellhub";
     rev = "v${version}";
-    hash = "sha256-+2YYTnQDU9AkCjWvUEsddgu8GVJk0VUCMkEeWhW/u0w=";
+    hash = "sha256-IQ51LNgQweRoH5qVaw/CiIzQXZWJ+M/4ZCGjdpR1LbY=";
   };
 
   modRoot = "./agent";
 
-  vendorHash = "sha256-lZ7W7YpigcVaLO9HoS5V379nyKHemRh9Z2NjlZbJcPg=";
+  vendorHash = "sha256-8C+1op5tK9Anzz20gFv10Ce9YJ0s291gVe7ICvMVAH0=";
 
   ldflags = [ "-s" "-w" "-X main.AgentVersion=v${version}" ];
 
