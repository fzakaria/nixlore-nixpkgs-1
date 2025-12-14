From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 05:54:27 +0000
Message-ID: <403310.r3574792134@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#pullrequestreview-3574792134
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signing off on the package, documentation, systemd and most of the option changes. The main thing remaining is figuring out if the `defaultSettings` are really necessary, and to build a small function that turns `true/false` Nix expressions into binary for Amule, so the options can use `types.bool` instead of `types.enum [ 0 1 ]`.

A test would also be good, but I understand if implementing it turns out to be difficult.
