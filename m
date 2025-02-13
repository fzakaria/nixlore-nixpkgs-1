From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Thu, 13 Feb 2025 16:43:56 +0000
Message-ID: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is closely related to https://github.com/NixOS/nixpkgs/pull/342338. Also see https://github.com/NixOS/nixpkgs/issues/342657.

Here we can discuss is `sudo` or `--use-remote-sudo` should be used with `nixos-rebuild switch`.

Context that triggered this issue:
https://matrix.to/#/#users:nixos.org
https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$kiwUm4NtvAMvswl0Wg12Dm5upHprhzf86vHemMNrxQk
https://nixos.org/manual/nixos/stable/#sec-changing-config

TL;DR is that Emily isn't fully convinced that `sudo` should be avoided and `--use-remote-sudo` used instead. Another point that was mentioned is that the activation script probably has some stuff that does not require root and other stuff that does. So perhaps the "attack vector" can be further reduced by only using root for those stuff that actually require it. Though I'm not really aware of what polkit actually is, so I can't really comment on this one.

CC @emilazy @SigmaSquadron @Aleksanaa @cafkafk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381814
