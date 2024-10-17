From: "ryardley" <ryardley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: unknown option `-I'
Date: Thu, 17 Oct 2024 06:42:29 +0000
Message-ID: <349182.c2418655139@nixpkgs.nixlore.dev>
In-Reply-To: <349182@nixpkgs.nixlore.dev>
References: <349182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349182#issuecomment-2418655139
X-GitHub-Login: ryardley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this should be in a different issue but this is certainly related as all of a sudden this is now failing when it used to work:

```
$ sudo nixos-rebuild switch -I nixos-config=./system/configuration.nix
/run/current-system/sw/bin/nixos-rebuild: unknown option `-I'
```
This is on a vanilla 24.05 install where I am pointing to my configuration. Is there a deprecation I was not aware of here?
