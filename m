From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: Add explicit semantics for building a non-ambient (non-Flakes) NixOS configuration
Date: Mon, 22 Apr 2024 21:42:17 +0000
Message-ID: <306109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306109
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See #248572 

> With that said, IMO, though, this shows that the use of `NIX_PATH` to provide a location to a configuration file is the wrong way to handle this. It may be wise to add a `--file` (or similar) flag that handles that, abstracting away the `NIX_PATH` pains  when building an arbitrary configuration. Though I'm unsure if this can be done with the current design.

 - https://github.com/NixOS/nixpkgs/issues/248572#issuecomment-2070998096

I'm unsure if this is desirable outright, but would help with the UX of `nixos-rebuild`. I remember when I started using NixOS, way back when, that I was confused about how the evaluation even was happening, and how intangible it felt.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306109
