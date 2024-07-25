From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keymapper: init module
Date: Thu, 25 Jul 2024 06:55:44 +0000
Message-ID: <328921.c2249593136@nixpkgs.nixlore.dev>
In-Reply-To: <328921@nixpkgs.nixlore.dev>
References: <328921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328921#issuecomment-2249593136
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A github workflow has been adjusted (https://github.com/NixOS/nixpkgs/pull/326407), could you trigger the ci again by pushing a new commit?
You should be required to reformat the files:
```
nix-shell
nixfmt 'nixos/tests/keymapper.nix' 'nixos/modules/services/hardware/keymapper.nix'
```
