From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: move asserts to broken to unbreak eval
Date: Mon, 04 Dec 2023 19:10:24 +0000
Message-ID: <272085.rc1414363024@nixpkgs.nixlore.dev>
In-Reply-To: <272085.rc1414332416@nixpkgs.nixlore.dev>
References: <272085@nixpkgs.nixlore.dev> <272085.rc1414332416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272085#discussion_r1414363024
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -57,6 +57,8 @@ let
>    # use compatible cuDNN (https://www.tensorflow.org/install/source#gpu)
>    # cudaPackages.cudnn led to this:
>    # https://github.com/tensorflow/tensorflow/issues/60398
> +  # NOTE: Make sure to update the broken condition in `meta` when there is a
> +  # cuDNN version bump.

That is cleaner; fixed in the latest!
