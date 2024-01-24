From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 10:39:20 +0000
Message-ID: <275195.rc1464710239@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1463038620@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1463038620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1464710239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +    # TypeError: _FlakyPlugin._make_test_flaky() got an unexpected keyword argument 'reruns'
> +    "test_parallel_env_transform_consistency"
> +
> +    # mujoco.FatalError: an OpenGL platform library has not been loaded into this process, this most likely means that a valid OpenGL context has not been created before mjr_makeContext was called
> +    "test_vecenvs_env"
> +
> +    # ValueError: Can't write images with one color channel.
> +    "test_log_video"

> But making tensorboard logger robust to 1d image seems to be the right thing to do, I can make a patch for that too.

Is [this](https://github.com/pytorch/rl/commit/24d14ad4ec405f1c827284e360a02c02006663eb) the patch in question ?
Also, when do you think that the next release of torchrl will be out ?
