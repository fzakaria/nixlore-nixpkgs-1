From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.spsdk: 2.5.0 -> 2.6.1
Date: Mon, 28 Apr 2025 16:35:19 +0000
Message-ID: <402515.rc2064061947@nixpkgs.nixlore.dev>
In-Reply-To: <402515.patch.4e1898a28eb0@nixpkgs.nixlore.dev>
References: <402515@nixpkgs.nixlore.dev> <402515.patch.4e1898a28eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402515#discussion_r2064061947
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +      doCheck = true;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Debugger probe plugin for SPSDK";
> +    homepage = "https://pypi.org/project/spsdk-pyocd";

```suggestion
    homepage = "https://github.com/nxp-mcuxpresso/spsdk_plugins/tree/main/pyocd";
```
