From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 16:47:57 +0000
Message-ID: <312465.c2117993280@nixpkgs.nixlore.dev>
In-Reply-To: <312465@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#issuecomment-2117993280
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, thanks for the PR!
> 
> Looks good overall. Some feedback:
> 
> * Could you format it with `nixfmt-rfc-style`?
> * ~As this package is not in repology, it would be nice to have a [`updateScript`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript) set up.~ See next comment.
>   
>   * ~You can probably steal this from other `mkYarnPackage` drvs: [micropad](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/micropad/update.sh), [pomerium](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/pomerium/updater.sh), etc.~

Thank you very much for the review, to be honest I didn't quite get why this was failing, since using mkYarnPackage seemed the right way to do it.

I'll try to update the whole PR with your inputs :)
