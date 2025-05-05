From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 20:06:35 +0000
Message-ID: <404226.c2852209446@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2852209446
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If everything is compiling, LGTM. We can handle organization of `luaPackages` outside of `overrides.nix` in another PR

I still haven't had time to get nixpkgs-review to use my community builder for darwin builds (it's finicky because I don't want to risk accidentally building something work related on there).

But I can try running it on the darwin builder.
