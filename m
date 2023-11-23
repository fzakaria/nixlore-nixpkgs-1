From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsautocomplete: doesn't attach to NixVim (neovim) since upgrade
Date: Thu, 23 Nov 2023 19:45:45 +0000
Message-ID: <269448.c1824854776@nixpkgs.nixlore.dev>
In-Reply-To: <269448@nixpkgs.nixlore.dev>
References: <269448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269448#issuecomment-1824854776
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just been testing it a bit as well and came to the same conclusion that it is an upstream problem. I reconfigured my nixvim to build the `fsautocomplete` from the nuget package and that one has the same issue.
> 
> How do I pin `fsautocomplete` in nixvim? 😅

sorry I am not familiar with nixvim, my neovim just calls fsautocomplete from PATH. So I've just installed an old version via

thats the commit just before 0.68.0 update
```
nix profile install github:nixos/nixpkgs/255ff0f5e98e6dc8e7bd8f0d21315f865833de79#fsautocomplet
```
