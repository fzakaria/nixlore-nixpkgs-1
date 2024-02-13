From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport master] tree-sitter: 0.20.8 -> 0.20.9
Date: Tue, 13 Feb 2024 11:15:46 +0000
Message-ID: <288314.c1941262523@nixpkgs.nixlore.dev>
In-Reply-To: <288314@nixpkgs.nixlore.dev>
References: <288314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288314#issuecomment-1941262523
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this is a blocker for neovim nightly for over 2 weeks now
> 
> Current nixpkgs master contains everything that was on `staging` branch 10 days ago, so I'm not sure where this "over 2 weeks" comes from.

I don't think you understood. neovim-nightly does not build without this tree-sitter version.
