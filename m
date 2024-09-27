From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asm-lsp: add support for darwin
Date: Fri, 27 Sep 2024 05:36:46 +0000
Message-ID: <344556.c2378436773@nixpkgs.nixlore.dev>
In-Reply-To: <344556@nixpkgs.nixlore.dev>
References: <344556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344556#issuecomment-2378436773
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please apply formatting in a different commit.
> 
> @NotAShelf could you elaborate on this, please? Do you wish me to apply a specific formatting for the changes in an additional commit? By "formatting" you mean a standard way of linting nix files or something else?

~~You are changing the formatting of the file in your commit, from nixpkgs-fmt to nixfmt. I'd prefer if formatting changes and platform changes were done in two separate commits.~~

I've noticed you have already applied my suggestion, though the formatting change should have the commit message `asm-lsp: format with nixfmt` or something similar.
