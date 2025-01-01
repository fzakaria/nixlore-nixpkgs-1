From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Wed, 01 Jan 2025 13:19:54 +0000
Message-ID: <369151.c2567007323@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2567007323
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea, tested. `nixosOptionNix = "${./nixos-option.nix}";` does indeed fix it.

Done.

Edit: run the tests locally, seems to be working now. Thanks @emilazy @ElvishJerricco.
