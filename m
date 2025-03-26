From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Wed, 26 Mar 2025 12:20:54 +0000
Message-ID: <393379.c2754218862@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2754218862
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> damnn it seems already used in the wild https://github.com/search?q=nvimSkipModule&type=code .
> 
> How do you suggest to fix that ? would
> 
> ```
> 
> if [ -v $nvimSkipModule ]; then
> 
>     
> 
>       nvimSkipModules=nvimSkipModule
> 
>       nix_warn "nvimSkipModule got renamed to nvimSkipModules"
> 
> fi
> 
> ```
> 
> be ok ?

If that works, that seems the cleanest. I wasn't aware of 'nix_warn'
