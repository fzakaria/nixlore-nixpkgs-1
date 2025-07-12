From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: nixos/mastodon: add fasp Sidekiq jobClasses
Date: Sat, 12 Jul 2025 09:05:31 +0000
Message-ID: <424545.patch.64e818d9e0d4@nixpkgs.nixlore.dev>
In-Reply-To: <424545@nixpkgs.nixlore.dev>
References: <424545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424545/commits/64e818d9e0d45a246d37b15d0f89f62352d0e6eb
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 97831f494d13..8b162f4f15ef 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -355,6 +355,7 @@ in
               jobClasses = lib.mkOption {
                 type = listOf (enum [
                   "default"
+                  "fasp"
                   "push"
                   "pull"
                   "mailers"
