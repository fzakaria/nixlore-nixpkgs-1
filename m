From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Sun, 24 Mar 2024 21:05:49 +0000
Message-ID: <297392.rc1536910992@nixpkgs.nixlore.dev>
In-Reply-To: <297392.patch.838750a9fd84@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev> <297392.patch.838750a9fd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#discussion_r1536910992
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
> @@ -36,13 +36,6 @@
>        '';
>      };
>      services.postfix.enable = true;
> -    nix = {
> -      distributedBuilds = true;
> -      buildMachines = [{
> -        hostName = "localhost";
> -        systems = [ system ];

It feels weird to me that this 'fixes' the tests. Is something broken in these settings upstream? I'm a bit confused. But great that at least a working configuration is found.
