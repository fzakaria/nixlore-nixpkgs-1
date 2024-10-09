From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Wed, 09 Oct 2024 00:56:03 +0000
Message-ID: <346917.rc1792658419@nixpkgs.nixlore.dev>
In-Reply-To: <346917.rc1790224181@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.rc1790224181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1792658419
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    parver
> +    pulumi
> +    semver
> +  ];
> +
> +  doCheck = false;

Thanks!
