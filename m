From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Tue, 10 Jun 2025 04:03:59 +0000
Message-ID: <412303.c2957612875@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-2957612875
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The challenge is that we pick electron.source or electron-bin depending on the platform

The results of the command `nix eval .#podman-desktop.meta --json | jq` are different on my mac and linux machines

https://github.com/NixOS/nixpkgs/pull/412304#issuecomment-2952497351
