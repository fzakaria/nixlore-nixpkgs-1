From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Tue, 23 Jul 2024 20:32:31 +0000
Message-ID: <289690.c2246259570@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2246259570
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like @NickCao has [a PR out](https://github.com/NixOS/nixpkgs/pull/328919) already 😄
> 
> Mind doing a `nix run .#nixpkgs-view -- --post-result 328919` on your Raspberry Pi, @jue89 ?

I'm sorry, currently cross-compiled RaspberryPi images are broken.
But I'm able to compile and can verify that created ELFs are working with some help from QEMU.
