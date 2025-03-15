From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-03-07
Date: Sat, 15 Mar 2025 11:24:20 +0000
Message-ID: <388171.c2726458022@nixpkgs.nixlore.dev>
In-Reply-To: <388171@nixpkgs.nixlore.dev>
References: <388171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388171#issuecomment-2726458022
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be an off-topic question.
> 
> I see xanmod have multiple variants for different x86-64 psABI level, like `linux-xanmod-x64v2` and `linux-xanmod-x64v3`. But I don't see them in the nixpkgs. Am I missed something or v1 is used in nixpkgs?

If you want to build it on your own, you can override it like here

https://github.com/Shawn8901/nixos-configuration/blob/dfbf216f6cac84194c15ef111874382790afbb28/packages/linux-xanmod-x86-64-v3/default.nix#L5

And you want then to use `packageFor` like that https://github.com/Shawn8901/nixos-configuration/blob/dfbf216f6cac84194c15ef111874382790afbb28/machines/pointalpha/hardware.nix#L37


I hope that helps.
