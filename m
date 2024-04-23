From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Tue, 23 Apr 2024 08:26:28 +0000
Message-ID: <302147.c2071717444@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2071717444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any case in which we would want to be able to build a Neovim plugin for any other lua versions?

None I can think of. 

> One of the labels is neovim (indicating that it's a Neovim plugin).
> This is either set via an input or picked up from the GitHub repo metadata.

I think defining it by an input that then enables the label makes more sense. How do you set `copy_directories` (= plugin/after/doc...) today ? isn't there a `neovim` input already ?
