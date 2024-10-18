From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 16:32:10 +0000
Message-ID: <341058.rc1806758973@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1806585929@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1806585929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806758973
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -70,6 +76,9 @@ in
>      };
>    };
>  
> +  config.virtualisation.diskSize = lib.mkDefault (3 * 1024);

I know numbers are kind ridiculous, but they're spaced apart to provide ample opportunity to wiggle more things in as needed. I'd go for like 1490, just for the unlikely case that something else needs to be in between.
