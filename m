From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Sat, 24 Feb 2024 23:12:18 +0000
Message-ID: <285855.c1962753893@nixpkgs.nixlore.dev>
In-Reply-To: <285855@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#issuecomment-1962753893
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm, see no evil, but there is a catch... `spoof list` does not list any interfaces, does this work for you? What are the results when you test it via `nixpkgs-review`?

Logs are long, i show `ip a` and `ifconfig` are listing interfaces but `spoof` does not
https://gist.github.com/raspher/ec727925208930e66816256ae5cb58d0

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.4703.c5101e457206`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/home/raspher/.cache/nixpkgs-review/pr-285855-2/nixpkgs`
```
