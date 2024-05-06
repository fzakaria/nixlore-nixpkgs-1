From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p python39Packages.debugpy` fails
Date: Mon, 06 May 2024 21:32:44 +0000
Message-ID: <309603.c2096960569@nixpkgs.nixlore.dev>
In-Reply-To: <309603@nixpkgs.nixlore.dev>
References: <309603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309603#issuecomment-2096960569
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python39Packages` aren't in the repo.

Seems to exist just fine.

```
$ nix build 'github:nixos/nixpkgs/nixos-23.11#python39Packages.python' --print-out-paths --no-link
/nix/store/kmcqrfim80saf8cyxscn6di9b89ll2lv-python3-3.9.19
```

Anyway, as the error says, 3.9 isn't supported for the package that throws said error, so you'll have to use a newer python. 3.9 is only getting security fixes anyway atm, so it's probably not suitable for normal use.
