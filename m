From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sat, 28 Dec 2024 11:42:14 +0000
Message-ID: <344875.c2564303999@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2564303999
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/38e0b3dd71910df448ba128fbe5b41fc8fba9627#aws-workspaces`

I get no font rendering now and a bunch of these errors:

`Fontconfig error: Cannot load default config file: No such file: (null)`

I think `dcv` needs to go in PATH and not LD_LIBRARY_PATH ?
