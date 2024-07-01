From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 16:48:14 +0000
Message-ID: <323696.c2200614705@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#issuecomment-2200614705
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it seems that only `lianad` gets built without `liana-cli` when `withGui` is false
> 
> @dunxen are you sure? this is what I get here:
> 
> ```
> $ nix-build -A lianad
> /nix/store/jjldm51jm0jss2lnac841v4725hbjcg1-lianad-5.0
> $ tree result        
> result
> ├── bin
> │   ├── liana-cli
> │   └── lianad
> └── etc
>     └── liana
>         └── config.toml
> 
> 4 directories, 3 files
> ```

You are correct. I mischecked the result.
