From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pleroma-migration references an uncaught dependency to hexdump
Date: Thu, 29 May 2025 12:32:31 +0000
Message-ID: <412070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412070
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2852f35f477e0f55e68b5f5e6d5a92242c215efc/nixos/modules/services/networking/pleroma.nix#L144C56-L144C63

This dependency on "hexdump" is missing, every new user is likely to trip on this. Refer to the {pkgs}/bin/hexdump or add it to the paths of the systemd unit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412070
