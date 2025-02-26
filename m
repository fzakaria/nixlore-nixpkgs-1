From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.snowplow-tracker: 1.0.4 -> 1.1.0
Date: Wed, 26 Feb 2025 21:57:08 +0000
Message-ID: <384667.rc1972478290@nixpkgs.nixlore.dev>
In-Reply-To: <384667.patch.03b90fef7cec@nixpkgs.nixlore.dev>
References: <384667@nixpkgs.nixlore.dev> <384667.patch.03b90fef7cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384667#discussion_r1972478290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-adapters/default.nix b/pkgs/development/python-modules/dbt-adapters/default.nix
> @@ -3,33 +3,38 @@
> [...]
> -  disabled = pythonOlder "3.8";
> -
> -  src = fetchFromGitHub {
> -    owner = "dbt-labs";
> -    repo = "dbt-adapters";
> -    tag = "v${version}";
> -    hash = "sha256-l2OwGbYFqUF6NOpIxmgyd7B3sCsZTCgu4noaSfwRFps=";
> +  # missing tags on GitHub

https://github.com/dbt-labs/dbt-adapters/issues/853
