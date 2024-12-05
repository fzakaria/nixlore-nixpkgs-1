From: "travgm" <travgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Thu, 05 Dec 2024 16:50:04 +0000
Message-ID: <361576.c2520904078@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#issuecomment-2520904078
X-GitHub-Login: travgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> description = "Decimal clock that breaks your day into a 1000 decimal minutes";
>   homepage = "https://github.com/travgm/dclock";
>   license = lib.licenses.mit;
>   maintainers = with lib.maintainers; [ travgm ];
>   mainProgram = "dclock";
> ```
> 
> It should be wrapped under the meta attribute 
> ```nix
> meta = {
>       description = "Decimal clock that breaks your day into a 1000 decimal minutes";
>       homepage = "https://github.com/travgm/dclock";
>       license = lib.licenses.mit;
>       maintainers = with lib.maintainers; [ travgm ];
>       mainProgram = "dclock";
> }
> ```

@genga898 @Aleksanaa 
This is resolved as the haskell package is different. The build is now successfully passing. 

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.section.md#chap-meta
