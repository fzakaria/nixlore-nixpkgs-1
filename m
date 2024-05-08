From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Wed, 08 May 2024 06:39:08 +0000
Message-ID: <302570.c2099848736@nixpkgs.nixlore.dev>
In-Reply-To: <302570@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#issuecomment-2099848736
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alienzj You can use `disabledModules`.
> 
> ```
> disabledModules  = [
>   "services/networking/jotta-cli.nix"
> ]
> ```

Thanks so much! It works.
