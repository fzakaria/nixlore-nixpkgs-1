From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Avoid remote mypy executions
Date: Wed, 25 Oct 2023 18:16:08 +0000
Message-ID: <261640.c1779809281@nixpkgs.nixlore.dev>
In-Reply-To: <261640@nixpkgs.nixlore.dev>
References: <261640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261640#issuecomment-1779809281
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have a look at the function's docs or source
> 
> ```
>    It is the same as adding the special fields
> 
>    `preferLocalBuild = true;`
>    `allowSubstitutes = false;`
> 
>    to a derivation’s attributes.
> ```

Thanks!  I misrecalled and thought it only sets `preferLocalBuild`, but this does explain things  :sweat_smile:
