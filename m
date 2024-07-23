From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.0.2 -> 1.1.1, add tests
Date: Tue, 23 Jul 2024 21:51:04 +0000
Message-ID: <329398.rc1688767541@nixpkgs.nixlore.dev>
In-Reply-To: <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
References: <329398@nixpkgs.nixlore.dev> <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329398#discussion_r1688767541
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -72,13 +90,120 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    "test_cached_url"
> +    "test_anonymous_s3"
> +    "test_protocols"
> +    "test_get_versioned_url_anon"
> +    "test_install_recursive_github"
> +    "test_failed_install_multiple"
> +
> +    # hardcoded /bin/ls path in "test"

You can easily patch it as I understand. Maybe use `substituteInPlace`
