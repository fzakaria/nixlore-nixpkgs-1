From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire overriding `LD_LIBRARY_PATH` environment variable is bad and wrong
Date: Fri, 13 Jun 2025 03:41:33 +0000
Message-ID: <416321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416321
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/568801456bb322ef8c765eda1470f8b3412fc946/nixos/modules/services/desktops/pipewire/pipewire.nix#L411

Causes all sorts of dynamic linking problems that would be much easier to fix if this variable were just not set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416321
