From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Wed, 25 Dec 2024 11:42:59 +0000
Message-ID: <368091.c2561853712@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2561853712
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that it's a nix bug, we currently have this:
- broken on lix 2.91.0 (wolfgangwalther)
- broken on nix 2.3.18 (wolfgangwalther)
- broken on nix 2.20.8 (wolfgangwalther)
- broken on nix 2.21.4 (wolfgangwalther)
- broken on nix 2.22.3 (wolfgangwalther)
- broken on nix 2.23.3 (wolfgangwalther)
- broken on nix 2.24.9 (wolfgangwalther / PostgREST CI)
- broken on nix 2.24.10 (vcunat)
- ~~working on nix 2.24.11 (kirillrdy)~~
- broken on nix 2.24.11 (wolfgangwalther)
- broken on nix 2.25.3 (wolfgangwalther)

It started failing in hydra here: https://hydra.nixos.org/build/281720533

The logs here don't show anything helpful: https://hydra.nixos.org/build/281937414 - essentially they are cut-off right before the error that I get.
