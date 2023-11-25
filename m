From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Sat, 25 Nov 2023 08:35:07 +0000
Message-ID: <264433.rc1404803142@nixpkgs.nixlore.dev>
In-Reply-To: <264433.rc1393772597@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.rc1393772597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1404803142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +$ source ~/some-venv/bin/activate
> +$ python
> +>>> import zmq
> +...
> +ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory
> +```
> +
> +A more complex scenario may be handled using ad hoc Nix shells:

You wouldn't really face the issue in ubuntu, so I think this manual is the right place.
