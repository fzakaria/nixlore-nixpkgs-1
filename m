From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 15:02:23 +0000
Message-ID: <401937.rc2484856395@nixpkgs.nixlore.dev>
In-Reply-To: <401937.rc2484844116@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.rc2484844116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484856395
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
> @@ -12,32 +12,40 @@ let
> [...]
> -
> -  appArmor = incusRunTest {
> -    all = true;
> -    appArmor = true;
> +  # appArmor = incusRunTest {
> +  #   all = true;
> +  #   appArmor = true;
> +  # };

I disabled tests, then re-enabled in later commits as they were fixed.
