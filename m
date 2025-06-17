From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Tue, 17 Jun 2025 09:25:56 +0000
Message-ID: <416030.c2979625211@nixpkgs.nixlore.dev>
In-Reply-To: <416030@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#issuecomment-2979625211
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you make a simple nixos module for it? Like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/bash/blesh.nix, just several lines

According to this:
https://github.com/NixOS/nixpkgs/blob/da2bef2f491e4b763ab297e0269ab3fe496fd9a5/nixos/modules/programs/bash/bash-completion.nix#L40-L42

I think just adding the package to `environment.systemPackages` should be enough.

Could you please help me test this? It works on my side, whether it's NixOS or Home Manager.
