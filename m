From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Thu, 14 Dec 2023 20:03:32 +0000
Message-ID: <273641.c1856504665@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1856504665
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TomaSajt, I just finished testing the package and every thing works just fine! Also, I tested the package in my personal nix configuration and the flag is working properly!
> 
> About versioning the package by name, would it be something like this? (I took a look in the examples @WolfangAukang cited)
> 
> ```shell
> └── simulide
> │       ├── generic.nix
> │       ├── simulide_0_4_15.nix
> │       ├── simulide_1_0_0.nix
> │       └── simulide_1_1_0.nix
> ```
> 
> Where it would be using the all_packages.nix to point to the correct version (So doing the packaging by the old method)? Just so I know if I understood the idea. But, if it is, I agree that we should finish this PR first, and then open another one.

I was thinking of something like this, yeah
