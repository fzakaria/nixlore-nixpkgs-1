From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-component.ntfy: fix typo
Date: Wed, 08 May 2024 15:53:36 +0000
Message-ID: <310142.patch.56391351b414@nixpkgs.nixlore.dev>
In-Reply-To: <310142@nixpkgs.nixlore.dev>
References: <310142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310142/commits/56391351b414c73cde0db5642524ec3fa6023fca
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/custom-components/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 3c6b8e52a98a..e090ac338513 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -32,7 +32,7 @@
 
   moonraker = callPackage ./moonraker {};
 
-  ntfy = callPackage ./nfty {};
+  ntfy = callPackage ./ntfy {};
 
   omnik_inverter = callPackage ./omnik_inverter {};
 
