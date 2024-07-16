From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Tue, 16 Jul 2024 11:57:01 +0000
Message-ID: <324602.rc1679262318@nixpkgs.nixlore.dev>
In-Reply-To: <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1679262318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pyyaml # pyyaml >3.13 != 5.4 is required; NixOS provides 6.0.1
> +    pulp
> +    requests
> +    rich
> +    tabulate
> +    # From source (skypilot v0.6.0)
> +    # Light weight requirement, can be replaced with "typing" once
> +    # we deprecate Python 3.7 (this will take a while).

Please drop all of those comments. They will be insanely quick out of date and we generally do not care about those precise details unless they have some importance.
