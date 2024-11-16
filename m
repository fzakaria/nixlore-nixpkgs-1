From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 17:05:42 +0000
Message-ID: <355680.c2480667824@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480667824
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/eddc58aebd2a2f232e76df9c64faa4d884acd1ea/pkgs/applications/editors/vim/plugins/overrides.nix#L1807

I'm not sure how to fix that properly. We can't let orgmode install the treesitter parser by itself on NixOS. By the way, orgmode uses a forked version of the parser.
