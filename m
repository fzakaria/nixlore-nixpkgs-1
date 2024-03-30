From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Sat, 30 Mar 2024 15:18:08 +0000
Message-ID: <294347.c2028113735@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028113735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This broke eval for packages where `src` can fail to eval, which is pretty much every package with binary-only sources. Reverting in #300247, this will need to be fixed and relanded along with #300177.
> 
> blurg. thanks for reverting.

https://hydra.nixos.org/build/254689522/nixlog/1/tail
`nix-instantiate -A brscan4 --show-trace --argstr system aarch64-linux`
