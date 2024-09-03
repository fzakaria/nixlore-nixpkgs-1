From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! home-assistant-custom-lovelace-components.horizon-card: init at 1.1.0
Date: Tue, 03 Sep 2024 15:00:55 +0000
Message-ID: <339265.patch.8ace6c8b33d9@nixpkgs.nixlore.dev>
In-Reply-To: <339265@nixpkgs.nixlore.dev>
References: <339265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339265/commits/8ace6c8b33d9196ae054b83c14cb35d69b91ba55
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/horizon-card/package.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index c22ecf4dceb6..1ff45fe2cd85 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -20,7 +20,7 @@ mkYarnPackage rec {
 
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-111sRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
+    hash = "sha256-gx1tDgNa3qRb0IdoLDK7TX0/XhV4bAjEMQSaaS1nQc0=";
   };
 
   buildPhase = ''
