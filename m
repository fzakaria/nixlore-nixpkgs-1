From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tor: improved nickname handling
Date: Thu, 03 Apr 2025 01:31:33 +0000
Message-ID: <395195.c2774104026@nixpkgs.nixlore.dev>
In-Reply-To: <395195@nixpkgs.nixlore.dev>
References: <395195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395195#issuecomment-2774104026
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can easily be fixed by just updating (`//`) the following attribute to use `lib.types.strMatching`:

https://github.com/NixOS/nixpkgs/blob/f90d0a338d95120763afc3ba43410ba3391ad77b/nixos/modules/services/security/tor.nix#L1061
