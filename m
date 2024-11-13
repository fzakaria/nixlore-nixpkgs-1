From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Wed, 13 Nov 2024 21:23:57 +0000
Message-ID: <354978.rc1841184420@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680366@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1841184420
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -1,84 +1,89 @@
> [...]
> +    depsBuildBuild = [
> +      bun
> +      nodejs-slim
>      ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> +    configurePhase = ''

@Aleksanaa on second thought, I won't post a new PR.

If you read the whole discussion from the top, you'll see that I did explain the reasons for everything I did, and that the same can't be said for the rework I've been asked to do.

I must say that I am really surprised that anyone who had read the discussion in this PR (or even just this thread that starts with someone commenting someone else's work with "this is stupid") might think that *I* may be the one not being respectful.

Having said that for the record, I am not going to make a big deal out of this and, in all honesty, this discussion has already been much more of a hassle for me than I care about contributing a package to nixos.

I am sure everyone involved in this discussion did their best and I truly believe the discussion ended up being so unproductive because of accidental misunderstandings.

I am also sure the three of us will be able to collaborate with no hitches the next time the opportunity arises.

edit: grammar
