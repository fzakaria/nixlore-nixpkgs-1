From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.nixosTest: Deprecate
Date: Thu, 07 Mar 2024 15:26:51 +0000
Message-ID: <293891.rc1516358652@nixpkgs.nixlore.dev>
In-Reply-To: <293891.patch.dd6474c6bdff@nixpkgs.nixlore.dev>
References: <293891@nixpkgs.nixlore.dev> <293891.patch.dd6474c6bdff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293891#discussion_r1516358652
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -118,6 +118,7 @@
>         * make sense for this evaluation of Nixpkgs.
>         */
>        nixosTesting =
> +        lib.warn "testers.nixosTest is deprecated. Use testers.runNixOSTest instead."

The ofborg failure could be fixed by moving this warning into the function body under `test:`. Non ideal that this is necessary though..
