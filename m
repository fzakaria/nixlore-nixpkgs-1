From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nvim-ghost
Date: Tue, 06 Aug 2024 09:34:43 +0000
Message-ID: <332676.c2270833498@nixpkgs.nixlore.dev>
In-Reply-To: <332676@nixpkgs.nixlore.dev>
References: <332676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332676#issuecomment-2270833498
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has an issue right now where I can't get it to work with buildVimPlugin and fetchFromGitHub because there's an install script that runs later and fetches a tarball, and tries to do so in the nix store because it's not thought with nix in mind. a native nix pakcage could fix that by doing that process separately. 
 [this is the tarball in question](https://github.com/subnut/nvim-ghost.nvim/releases/download/v0.5.4/nvim-ghost-linux.tar.gz)
