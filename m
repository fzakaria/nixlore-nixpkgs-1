From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zammad: service can't be configured without a locally running progresql
Date: Tue, 07 Jan 2025 11:26:00 +0000
Message-ID: <371757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371757
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no check for `services.zammad.database.createLocally` and there for systemd service failes because no local postgres service is running.

https://github.com/NixOS/nixpkgs/blob/cbd8ec4de4469333c82ff40d057350c30e9f7d36/nixos/modules/services/development/zammad.nix#L304

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371757
