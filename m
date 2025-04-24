From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 22:04:15 +0000
Message-ID: <399356.c2828965810@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2828965810
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zh4ngx why is putting the `postExtract` in the extract not a option for you?
> 
> I think the change to extractType2 is not necessary.
> 
> I've created #401415 that solves this like other packages for example
> 
> https://github.com/NixOS/nixpkgs/blob/94bf536ca041f278581f1f35244c94ceb56add71/pkgs/by-name/je/jetbrains-toolbox/package.nix#L44

We explored what you're proposing in this [issue](https://github.com/NixOS/nixpkgs/issues/389967) and [PR](https://github.com/NixOS/nixpkgs/pull/395624), but switching to `wrapAppImage` broke the `nix-update` script - [see my previous comment](https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2828950887).
