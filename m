From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Thu, 11 Jan 2024 17:21:23 +0000
Message-ID: <275195.rc1449172703@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1449172703
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    "test_rollout"
> +    "test_parallel_trans_env_check"
> +    "test_serial_trans_env_check"
> +    "test_single_trans_env_check"
> +    "test_td_creation_from_spec"
> +    "test_trans_parallel_env_check"
> +    "test_trans_serial_env_check"
> +    "test_transform_env"

it would be good to link to upstream issues for these, but not necessarily a blocker
