From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.10.3 on Darwin freezes
Date: Sat, 28 Dec 2024 23:13:13 +0000
Message-ID: <368247.c2564553677@nixpkgs.nixlore.dev>
In-Reply-To: <368247@nixpkgs.nixlore.dev>
References: <368247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368247#issuecomment-2564553677
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is linked to those issues:
- https://github.com/neovim/neovim/issues/31163
- https://github.com/tree-sitter/tree-sitter/issues/3930

It seems to be a bug in tree-sitter 0.24.4, that is fixed in 0.24.5
