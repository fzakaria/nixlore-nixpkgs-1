From: "adamoudad" <adam.oudad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Mon, 29 Jul 2024 14:45:52 +0000
Message-ID: <330874.patch.8b26db9b889b@nixpkgs.nixlore.dev>
In-Reply-To: <330874@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874/commits/8b26db9b889bacbc51dbffa9a2e2ec81bb266c7b
X-GitHub-Login: adamoudad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 1e4e34a4f167..2a692ac75d35 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -438,6 +438,7 @@ in
                 "hmac-sha2-512-etm@openssh.com"
                 "hmac-sha2-256-etm@openssh.com"
                 "umac-128-etm@openssh.com"
+                "hmac-sha2-512"
               ];
               description = ''
                 Allowed MACs
