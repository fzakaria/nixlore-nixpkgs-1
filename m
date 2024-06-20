From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Thu, 20 Jun 2024 16:14:07 +0000
Message-ID: <315143.c2181072693@nixpkgs.nixlore.dev>
In-Reply-To: <315143@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#issuecomment-2181072693
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the point of this package now if it doesn't produce any themes in `$out`?
> 
> ```
> [kranzes@pongo ~/.cache/nixpkgs-review/pr-315143/results/catppuccin-gtk]$ tree
> .
> └── share
>     └── themes
> 
> 3 directories, 0 files
> ```
> 
> Edit: It seems there was a build failure, why was this merged?
> 
> https://hydra.nixos.org/build/263568619/log

Yeah this PR seems to have broke catppuccin gtk theming for me..

![image](https://github.com/NixOS/nixpkgs/assets/1778670/7fafd6f3-c879-45e4-828e-2f9a547cf057)
