From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Wed, 21 Aug 2024 13:07:21 +0000
Message-ID: <336136.rc1725023722@nixpkgs.nixlore.dev>
In-Reply-To: <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev> <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#discussion_r1725023722
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pluggy
> +  ];
> +
> +  pythonImportscheck = [ "sknetwork" ];
> +
> +  meta = {
> +    description = "Free software library in Python for machine learning on graphs";
> +    changelog = "https://raw.githubusercontent.com/sknetwork-team/scikit-network/master/HISTORY.rst";

```suggestion
    changelog = "https://github.com/sknetwork-team/scikit-network/blob/v${version}/HISTORY.rst"
```
