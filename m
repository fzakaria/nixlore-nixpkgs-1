From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.11] tailscale: 1.58.2 -> 1.66.4
Date: Wed, 22 May 2024 17:23:19 +0000
Message-ID: <313691.c2125375178@nixpkgs.nixlore.dev>
In-Reply-To: <313691@nixpkgs.nixlore.dev>
References: <313691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313691#issuecomment-2125375178
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, maybe not; the current eval failure is unrelated to your PR's contents:

```
       error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory
```
