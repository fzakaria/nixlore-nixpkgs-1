From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 09:59:52 +0000
Message-ID: <263308.rc1371479487@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371473990@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371473990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371479487
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -597,6 +597,7 @@ mapAliases ({
>    nix_2_4 = nixVersions.nix_2_4;
>    nix_2_5 = nixVersions.nix_2_5;
>    nix_2_6 = nixVersions.nix_2_6;
> +  nixops = nixops_unstable;

Is it usable in the stable release? If so, we need to deprecate it with a warning or error
