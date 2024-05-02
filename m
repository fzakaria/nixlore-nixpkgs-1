From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Thu, 02 May 2024 14:28:32 +0000
Message-ID: <305773.c2090634732@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#issuecomment-2090634732
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, I completely forgot to update that hash, not sure why it built!
> 
> Since the hash was the same, nix reused the old version's source. There are two things you could do to prevent that sort of issue:
> 
>     * add a test with [`testVersion`](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion) ;
> 
>     * use an [`updateScript`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript) instead of updating manually.
> 
> 
> @Sigmanificient, would you want to do that yourself, or should I do it prior to merging?

May you go ahead, I'm not fully sure how you want to do it
