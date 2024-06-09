From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adguardhome: misleading assertion message
Date: Sun, 09 Jun 2024 07:17:58 +0000
Message-ID: <318460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318460
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/9b5328b7f761a7bbdc0e332ac4cf076a3eedb89b/nixos/modules/services/networking/adguardhome.nix#L143

Should be `settings.bind_port` (copy paste error)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318460
