From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-probability: 0.19.0 -> 0.21.0
Date: Wed, 08 Nov 2023 09:01:22 +0000
Message-ID: <266225.rc1386230071@nixpkgs.nixlore.dev>
In-Reply-To: <266225.patch.1cffb044be96@nixpkgs.nixlore.dev>
References: <266225@nixpkgs.nixlore.dev> <266225.patch.1cffb044be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266225#discussion_r1386230071
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -117,6 +117,6 @@ in buildPythonPackage {
>      description = "Library for probabilistic reasoning and statistical analysis";
>      homepage = "https://www.tensorflow.org/probability/";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [];  # This package is maintainerless.
> +    maintainers = with maintainers; [ GaetanLepage ];

Thanks for being the maintainer.
Could you please change this in another commit, `python311Packages.tensorflow-probability: add GaetanLepage as maintainers`?
