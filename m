From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-option` needs rewriting
Date: Tue, 05 Mar 2024 17:23:50 +0000
Message-ID: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had the displeasure of touching this code in https://github.com/NixOS/nixpkgs/pull/293542, and it is obvious that this tool has utterly bitrotted. I am not convinced it should be using the C++ API to begin with.

It really should be rewritten to use the CLI or C API. All the info is there and can absolutely be acquired via the CLI with a clever bit of Nix scripting.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293543
