From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mullvad
Date: Tue, 24 Sep 2024 21:48:50 +0000
Message-ID: <344107.c2372449155@nixpkgs.nixlore.dev>
In-Reply-To: <344107@nixpkgs.nixlore.dev>
References: <344107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344107#issuecomment-2372449155
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I just checked out the latest `master` (2450bc7d10ecd7e436b7bd31badd191ff7afbcbf) and I can build it just fine:
> 
> ```
> $ git rev-parse HEAD
> 2450bc7d10ecd7e436b7bd31badd191ff7afbcbf
> $ nix build .#mullvad --print-out-paths --no-link
> /nix/store/f57ix58303pcj0l4z2bxkdmhd2ysjz5m-mullvad-2024.4
> ```
> 
> Could you try updating your Nixpkgs and try again? What is "nh"? How can I reproduce this issue?

[nh is here](https://github.com/viperML/nh)

I'll try to build one more today
