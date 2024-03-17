From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Sun, 17 Mar 2024 17:51:30 +0000
Message-ID: <296653.rc1527571955@nixpkgs.nixlore.dev>
In-Reply-To: <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1527571955
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
> @@ -6,9 +6,12 @@
>  , SystemConfiguration
>  , nixosTests
>  , nix-update-script
> +, config
> +, cudaSupport ? config.cudaSupport
> +, cudatoolkit

`cudaPackages` instead
