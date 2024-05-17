From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "geos: fix build for darwin"
Date: Fri, 17 May 2024 09:17:52 +0000
Message-ID: <312402.r2062761213@nixpkgs.nixlore.dev>
In-Reply-To: <312402@nixpkgs.nixlore.dev>
References: <312402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312402#pullrequestreview-2062761213
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I found the logs by searching through my browser history and opening a couple dozen hydra pages!

It seems to be this one about `kikit`:

> https://hydra.nixos.org/build/258117947

![image](https://github.com/NixOS/nixpkgs/assets/53050011/309500d9-3fb6-4d99-a118-986eb40304ca)

The build instead fails to due to missing `libngspice`... but it's for `kicad-base`:
> https://hydra.nixos.org/build/258117947/nixlog/4

Not even `ngspice`, double error, yikes.
I made quite a mistake here! not even sure how i came to this confustion

Total mistake sorry :<

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
