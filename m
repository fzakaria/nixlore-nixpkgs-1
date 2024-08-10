From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Sat, 10 Aug 2024 00:48:31 +0000
Message-ID: <286496.rc1712435338@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1712435338
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nf-core/default.nix b/pkgs/development/python-modules/nf-core/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  prompt-toolkit,
> +  pytest,
> +  pytest-workflow,
> +  pyyaml,
> +  questionary,
> +  # NOTE Not going to support as it would require packaging up 10+ additional
> +  # packages and is a niche feature nf-core plans on dropping support for
> +  # refgenie

This comment should be just before `pythonRemoveDeps`.
We won't know that something is missing until it is explicitly removed.
