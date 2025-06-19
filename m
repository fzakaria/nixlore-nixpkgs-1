From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 19 Jun 2025 18:47:21 +0000
Message-ID: <391520.c2988891125@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2988891125
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to block this, just want some clarity - what will be the effects of this PR on consumers?

I went through and made a list of the broken grammars after this:
```
dart
eex
elisp
elixir 
elm 
fish 
gleam 
glimmer
graphql 
haskell 
hcl
just 
latex 
lua 
make 
nix 
norg 
perl 
r 
river 
scss 
solidity 
sparql 
sql 
tiger 
tsq 
typst 
vim 
vue 
wing 
yaml
```
Is the intention to fix some of the more high profile ones in staging, or just push this out quickly to unstable, and hope that upstream issues are resolved? I worry that some of the more high-profile grammars being marked as broken based on failing tests (especially if they seem to be working fine in practice) will leave their consumers to come into this PR to yell at us for merging this.

Not against this PR, to be clear! I just want to mention this kind of thing before we get an angry mob mentioning it after-the-fact.
