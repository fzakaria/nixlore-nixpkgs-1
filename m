From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 19:40:43 +0000
Message-ID: <388749.c2711643844@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711643844
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but if I remove the -i flag, the issue in #388518 arises again
> 
> Please try if [7b57f38](https://github.com/NixOS/nixpkgs/commit/7b57f3840d5dd7c155d7f5f641bb35c690061b06) fixes this

yes, it now can be run as `env -i HOME=/home/nikita /nix/store/01s1q442ann0minnx9h9c433pxvq83xi-ecc-1.0.27/bin/ecc-rs a.bpf.c`.

this fixes part of the problem, but not the original one.
