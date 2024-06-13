From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama.tests: fix the eval
Date: Thu, 13 Jun 2024 09:31:51 +0000
Message-ID: <319518.c2165125178@nixpkgs.nixlore.dev>
In-Reply-To: <319518@nixpkgs.nixlore.dev>
References: <319518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319518#issuecomment-2165125178
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [nix-shell:~/.cache/nixpkgs-review/pr-319518/nixpkgs]$ nix-build -A ollama.tests
> > ...
> > error: Package ‘cuda-merged-12.2’ in /home/kirillvr/.cache/nixpkgs-review/pr-319518/nixpkgs/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix:83 has an unfree license (‘CUDA EULA’), refusing to evaluate.
> 
> You might want to try with `NIXPKGS_ALLOW_UNFREE=1`. For example `NIXPKGS_ALLOW_UNFREE=1 nix-build -A ollama.tests`

ah yeah, thanks, too tired to read error messages :-)
