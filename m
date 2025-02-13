From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Thu, 13 Feb 2025 19:09:07 +0000
Message-ID: <381814.c2657493118@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-2657493118
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--use-remote-sudo` only escalates for activation. As long as it works correctly, that's the ideal scenario. The only thing I'm not sure is if it works well with `--upgrade`/`--upgrade-all` for root's channels.

As for the flag's name, sure the name could be improved, especially as we now have `nixos-rebuild-ng` which doesn't have to make the mistakes of the current `nixos-rebuild`.

Also the matrix chat isn't publicly accessible, can you point out the relevant bits here?
