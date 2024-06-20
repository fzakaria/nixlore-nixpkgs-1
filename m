From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install just Symbols Only Nerd Font
Date: Thu, 20 Jun 2024 15:03:58 +0000
Message-ID: <321263.c2180931598@nixpkgs.nixlore.dev>
In-Reply-To: <321263@nixpkgs.nixlore.dev>
References: <321263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321263#issuecomment-2180931598
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `NerdFontsSymbolsOnly`, which is probably what you want:
https://github.com/NixOS/nixpkgs/blob/d603719ec6e294f034936c0d0dc06f689d91b6c3/pkgs/data/fonts/nerdfonts/shas.nix#L51
At least there does not seem to be anything else similar in upstream releases list:
https://github.com/ryanoasis/nerd-fonts/releases/tag/v3.2.1
