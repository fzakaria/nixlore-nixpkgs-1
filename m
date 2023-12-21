From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Thu, 21 Dec 2023 21:53:51 +0000
Message-ID: <275283.rc1434542484@nixpkgs.nixlore.dev>
In-Reply-To: <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.patch.f58c5e715444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1434542484
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -0,0 +1,75 @@
> +{ name
> +, fileSystems
> +, partitions
> +, split
> +, seed
> +, definitionsDirectory

Can you please separate the "arguments" from the packages? E.g. by moving the arguments to the bottom and adding a comment saying something like "arguments".
