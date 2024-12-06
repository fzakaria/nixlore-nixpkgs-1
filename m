From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nidaqmx: 0.5.7 -> 1.0.2
Date: Fri, 06 Dec 2024 05:39:01 +0000
Message-ID: <362292.rc1872634953@nixpkgs.nixlore.dev>
In-Reply-To: <362292.patch.9c1ac764a23b@nixpkgs.nixlore.dev>
References: <362292@nixpkgs.nixlore.dev> <362292.patch.9c1ac764a23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362292#discussion_r1872634953
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hightime/default.nix b/pkgs/development/python-modules/hightime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

**[nixpkgs-lint]** reported by [reviewdog](https://github.com/reviewdog/reviewdog) :dog:
pytest-cov in nativeCheckInputs - remove this from nativeCheckInputs or change to pytest-cov-stub
