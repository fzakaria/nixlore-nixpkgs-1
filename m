From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: remove emilylange from maintainers
Date: Tue, 08 Apr 2025 15:42:48 +0000
Message-ID: <397149.patch.4d12ab650aeb@nixpkgs.nixlore.dev>
In-Reply-To: <397149@nixpkgs.nixlore.dev>
References: <397149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397149/commits/4d12ab650aeb9f10ac27beaec447ffeac6abc54f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was added based on my maintainership in grafana-agent.

And now that grafana-agent was dropped from nixpkgs, I had a deeper look
at grafana-alloy once again and I am still not happy with it.

So I decided to migrate to something else than grafana-alloy and am
dropping my maintainership accordingly.
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 84383c352580..4e9b416979d9 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -146,7 +146,6 @@ buildGoModule rec {
     maintainers = with maintainers; [
       azahi
       flokli
-      emilylange
       hbjydev
     ];
     platforms = lib.platforms.unix;
