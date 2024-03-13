From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Wed, 13 Mar 2024 09:00:27 +0000
Message-ID: <295279.rc1522794729@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1521413766@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1521413766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1522794729
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> +
> +  ## optionsNix
> +
> +  - Raw options in Nix format.
> +
> +  # Example
> +
> +  A minimal usage example requires evaluating the included module options.

sorry i not sure i understand the feedback correctly. Changed it to "included modules" now.
