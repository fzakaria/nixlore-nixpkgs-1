From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 15:40:22 +0000
Message-ID: <275195.rc1465111381@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1464855212@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1464855212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1465111381
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +  ++ passthru.optional-dependencies.atari
> +  ++ passthru.optional-dependencies.gym-continuous
> +  ++ passthru.optional-dependencies.rendering;
> +
> +  disabledTests = [
> +    # mujoco.FatalError: an OpenGL platform library has not been loaded into this process, this most likely means that a valid OpenGL context has not been created before mjr_makeContext was called
> +    "test_vecenvs_env"
> +

> @NickCao would you mind opening a follow-up PR or pushing to this branch? Enabling the test sounds desirable, but not strictly necessary?

Will do, indeed not a must, but nice to have.
