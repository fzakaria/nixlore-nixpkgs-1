From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make urbit vera 3.0 be the latest on nixos
Date: Sun, 12 May 2024 21:42:15 +0000
Message-ID: <310890.c2106382956@nixpkgs.nixlore.dev>
In-Reply-To: <310890@nixpkgs.nixlore.dev>
References: <310890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310890#issuecomment-2106382956
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you got the hash for x86_64-linux wrong:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/qvynrkgbwmg626v2lqq3cb1brbix5cb8-source.drv':
>          specified: sha256-wQY3I/HM816vI2NYAvtaYDga64n3nkUEtNd6G8w3hgU=
>             got:    sha256-ip35d9YgwFEkNb+1h+8WYBgUm+QlckvHhlAT69TpeYg=
> ```

Those were the hashes I got when I downloaded the zip. @pluiedev What is the best way to get the hash correctly for Nix? I'll go back and I'll do it the right way. I am very new to this language..
