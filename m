From: "adamoudad" <adam.oudad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add all recommended Macs for OpenSSH
Date: Mon, 29 Jul 2024 14:45:53 +0000
Message-ID: <330874.patch.b64eb21a86e1@nixpkgs.nixlore.dev>
In-Reply-To: <330874@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874/commits/b64eb21a86e1ab19d2ee910c3cdd8221a6995a49
X-GitHub-Login: adamoudad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mirko Lenz <mirko@lenz.am>
---
 nixos/modules/services/networking/ssh/sshd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 2a692ac75d35..0cd01911f074 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -439,6 +439,8 @@ in
                 "hmac-sha2-256-etm@openssh.com"
                 "umac-128-etm@openssh.com"
                 "hmac-sha2-512"
+                "hmac-sha2-256"
+                "umac-128@openssh.com"
               ];
               description = ''
                 Allowed MACs
