From: "Maximilian Staab" <maximilian.staab@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/evcc: allow avahi discovery of eebus devices
Date: Thu, 03 Apr 2025 07:29:55 +0000
Message-ID: <395686.patch.bef6e4224257@nixpkgs.nixlore.dev>
In-Reply-To: <395686@nixpkgs.nixlore.dev>
References: <395686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395686/commits/bef6e42242573cedefdfa1f55006f93aa808c1bc
X-GitHub-Login: Maximilian-Staab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required for some wallboxes
---
 nixos/modules/services/home-automation/evcc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/evcc.nix b/nixos/modules/services/home-automation/evcc.nix
index 32d327da9a84..9708a3ce16f1 100644
--- a/nixos/modules/services/home-automation/evcc.nix
+++ b/nixos/modules/services/home-automation/evcc.nix
@@ -113,6 +113,7 @@ in
           "AF_INET"
           "AF_INET6"
           "AF_UNIX"
+          "AF_NETLINK"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
