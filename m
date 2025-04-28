From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: chroot into mastodon home directory to prevent error
Date: Mon, 28 Apr 2025 16:56:01 +0000
Message-ID: <392447.c2835892568@nixpkgs.nixlore.dev>
In-Reply-To: <392447@nixpkgs.nixlore.dev>
References: <392447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392447#issuecomment-2835892568
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot run command `mastodon-tootctl`:
```
sudo: you are not permitted to use the -R option with /nix/store/xzgzq5r72559bh839hxgk3z3bl3ib2iy-mastodon-4.3.7/bin/tootctl
```

I've used this option all the time before:
```
sudo su - mastodon -s /bin/sh -c 'mastodon-tootctl'
```
