From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: 0.31.5 -> 0.31.7
Date: Fri, 26 Jan 2024 07:29:39 +0000
Message-ID: <281794.c1911604312@nixpkgs.nixlore.dev>
In-Reply-To: <281794@nixpkgs.nixlore.dev>
References: <281794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281794#issuecomment-1911604312
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 281794` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> LGTM
> 
> Darwin failure matches https://hydra.nixos.org/build/246706230, lets not block the bump and defer fixing it to a separate PR

Must be a flake, the last evaluation of the same version built successfully: https://hydra.nixos.org/job/nixpkgs/trunk/k9s.x86_64-darwin/all
I'll keep an eye on this.
