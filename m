From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Wed, 08 May 2024 01:18:16 +0000
Message-ID: <302570.c2099554229@nixpkgs.nixlore.dev>
In-Reply-To: <302570@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#issuecomment-2099554229
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, after two days, I still meet this issue:

```
error: The option `user' in module `/nix/store/yp4xjx4z6pw00sy0fkx3ixjrahkyqa7x-source' would be a parent of the following options, but its type `attribute set' does not support nested options.
        - option(s) with prefix `user.services' in module `/nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source/nixos/modules/services/networking/jotta-cli.nix
```

I don't know how to fix it manually.

It there any way to hot fix it?
