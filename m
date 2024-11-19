From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Tue, 19 Nov 2024 23:37:34 +0000
Message-ID: <342790.c2486986276@nixpkgs.nixlore.dev>
In-Reply-To: <342790@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#issuecomment-2486986276
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not build for me on x86-64-linux
> 
> ```
> these 2 derivations will be built:
>   /nix/store/j233j3wjp48bmaa3drlvcgin8yqqwsrm-source.drv
>   /nix/store/rqkxj3fvxycwfihldxacqygrsnq5jr7k-poac-0.10.1.drv
> building '/nix/store/j233j3wjp48bmaa3drlvcgin8yqqwsrm-source.drv'...
> exporting https://github.com/poac-dev/poac.git (rev refs/tags/v0.10.1) into /nix/store/lv14b5dvzrbydr0xxxk2s4nqq6kn7f32-source
> Initialized empty Git repository in /nix/store/lv14b5dvzrbydr0xxxk2s4nqq6kn7f32-source/.git/
> fatal: couldn't find remote ref refs/tags/v0.10.1
> remote: Enumerating objects: 156, done.
> remote: Counting objects: 100% (156/156), done.
> remote: Compressing objects: 100% (143/143), done.
> remote: Total 156 (delta 8), reused 80 (delta 6), pack-reused 0 (from 0)
> Receiving objects: 100% (156/156), 126.76 KiB | 3.96 MiB/s, done.
> Resolving deltas: 100% (8/8), done.
> From https://github.com/poac-dev/poac
>  * branch            HEAD       -> FETCH_HEAD
> fatal: Not a valid object name 
> Unrecognized git object type: 
> Unable to checkout refs/tags/v0.10.1 from https://github.com/poac-dev/poac.git.
> ```

Thank you very much. I had fixed that.
