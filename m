From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 14:20:58 +0000
Message-ID: <277394.rc1438275284@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437945865@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437945865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438275284
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, torchvision
> +, tqdm
> +, urllib3
> +, waitress
> +, flask
> +}:
> +
> +buildPythonPackage rec {

> About this double behaviour there is the following:

Thanks for letting me know. I know that because I have reviewed hundreds of python packages.
I'm talking about the document of backgroundremover.

> BTW machine learning stuff break a lot in my experience when it's "homemade", like custom architectures

It's not just extensions. I've seen and fixed a lot of libraries over the past year that don't keep up with updates of numpy, pillow, torch, etc.

> Stuff works without low level headache, it's wonderful, at least on CPU and NVidia.

This is because cuda maintainers and other maintainers are constantly paying attention.
