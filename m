From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Mon, 13 May 2024 02:37:04 +0000
Message-ID: <273170.c2106529720@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-2106529720
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fixed by #254405
> 
> Can you explain, please? For me it looks like it was partially reverted by https://github.com/ryan4yin/nix-config/pull/123/files but as another comment stated (don't know why it's gone/not showing up for me?):
> 
> Nix path is set to: `nixpkgs=flake:nixpkgs` then but but action e.g. "nix-shell -p jq" fail with:
> 
> ```
> error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 
>        at «none»:0: (source not available)
> ```

Sorry, I made a mistake, this issue has not been resolved yet.
