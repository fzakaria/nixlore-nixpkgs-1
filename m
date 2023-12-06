From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Wed, 06 Dec 2023 23:07:02 +0000
Message-ID: <272139.c1843832074@nixpkgs.nixlore.dev>
In-Reply-To: <272139@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#issuecomment-1843832074
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy It seems there is an [issue with Gitkraken on NixOS](https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1842901179), unrelated to this PR, but still.
> 
> Should I put this PR in draft until I can include the relevant fix? Or should @sheepforce create a PR to fix the issue on its own?

not sure if its same issue what what is described https://github.com/NixOS/nixpkgs/issues/267434

but for me, commit graph didnt render because by default gitkranen bundles own git, which doesnt run on nixos, in preferences change to use git from nixos fixes the issue

![image](https://github.com/NixOS/nixpkgs/assets/12160/64dfa88c-f13e-428a-95b0-2bc9fbedadef)
