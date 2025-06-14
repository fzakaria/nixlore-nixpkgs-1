From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duckdb-engine: 0.15.0 -> 0.17.0
Date: Sat, 14 Jun 2025 01:44:13 +0000
Message-ID: <416520.rc2146347338@nixpkgs.nixlore.dev>
In-Reply-To: <416520.rc2146289040@nixpkgs.nixlore.dev>
References: <416520@nixpkgs.nixlore.dev> <416520.rc2146289040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416520#discussion_r2146347338
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
> @@ -76,10 +78,10 @@ buildPythonPackage rec {
>      # user agent not available in nixpkgs
>      "test_user_agent"
>      "test_user_agent_with_custom_user_agent"
> +    # Number of examples > settings.maxExamples
> +    "test_simple_string"

After looking at the upstream, the test was fine but generated output that looked like an error. Dropped these two lines and it works.
