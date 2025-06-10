From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: doesn't work for some options
Date: Tue, 10 Jun 2025 18:01:29 +0000
Message-ID: <414131.c2960171473@nixpkgs.nixlore.dev>
In-Reply-To: <414131@nixpkgs.nixlore.dev>
References: <414131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414131#issuecomment-2960171473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because the option is declared differently: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/installer/tools/tools.nix#L319

We might handle the case better, like only print the error at the position of path. We might also improve the helper function in this example.

I'll take a look tomorrow.
