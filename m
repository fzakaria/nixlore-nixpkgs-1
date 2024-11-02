From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jupysql: disable broken tests due to duckdb>=1.1.0
Date: Sat, 02 Nov 2024 12:36:27 +0000
Message-ID: <352864.rc1826561769@nixpkgs.nixlore.dev>
In-Reply-To: <352864.patch.e7998d1f1f6b@nixpkgs.nixlore.dev>
References: <352864@nixpkgs.nixlore.dev> <352864.patch.e7998d1f1f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352864#discussion_r1826561769
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
> @@ -84,6 +84,21 @@ buildPythonPackage rec {
> [...]
> +    "test_resultset_dataframe"
> +    "test_resultset_csv"
> +    "test_resultset_str"
> +    "test_resultset_repr_html_when_feedback_is_2"
> +    "test_resultset_repr_html_with_reduced_feedback"
> +    "test_invalid_operation_error"
> +    "test_resultset_config_autolimit_dict"
> +    # https://github.com/ploomber/jupysql/issues/1030

Did you mean to put the link next to the other comment above the new entries?
