From: "jan-kouba" <jan-kouba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing packages when running nixos tests
Date: Wed, 01 Nov 2023 09:32:45 +0000
Message-ID: <264577.c1788664177@nixpkgs.nixlore.dev>
In-Reply-To: <264577@nixpkgs.nixlore.dev>
References: <264577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264577#issuecomment-1788664177
X-GitHub-Login: jan-kouba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kirillrdy, thanks for quick response!

OK, I understand now. I fixed the issue by not using the aliases (`pkgs.gitAndTools.git` -> `pkgs.git`, `pkgs.kate` -> `pkgs.plasma5Packages.kate`).

It would be helpful, if there is some note about this (aliases not being included) in the NixOS manual.
Also a suggestion how to find the non-aliased package path would help. I just used `nix search nixpkgs <package-name>` and just guessed what is the non aliased path.
