From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-channel --update` should print new channel version
Date: Sat, 13 Jul 2024 18:00:06 +0000
Message-ID: <326876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326876
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Based on how difficult it is to [figure out which commit a channel is pointing to](https://stackoverflow.com/q/66124085/96588), it would be useful if `nix-channel --update` (and ideally `nixos-rebuild […] --upgrade-all`) would print the channel name/commit ID mapping. This would also help debugging when builds fail.

### Steps to reproduce

See above.

## Technical details

Not applicable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326876
