From: "MathisFederico" <MathisFederico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hebg: init 0.2.4
Date: Wed, 21 Aug 2024 14:52:28 +0000
Message-ID: <335566.rc1725203489@nixpkgs.nixlore.dev>
In-Reply-To: <335566.rc1725042169@nixpkgs.nixlore.dev>
References: <335566@nixpkgs.nixlore.dev> <335566.rc1725042169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335566#discussion_r1725203489
X-GitHub-Login: MathisFederico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  propagatedBuildInputs = [
> +    networkx
> +    matplotlib
> +    numpy
> +    tqdm
> +    scipy
> +  ];
> +

I did for hebg, I'm not sure that is what you wanted tough
