From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.prettytable: 3.11.0 -> 3.12.0; python312Packages.jupysql: 0.10.13 -> 0.10.16
Date: Wed, 11 Dec 2024 11:53:24 +0000
Message-ID: <359274.rc1880051514@nixpkgs.nixlore.dev>
In-Reply-To: <359274.patch.9745ad0a8216@nixpkgs.nixlore.dev>
References: <359274@nixpkgs.nixlore.dev> <359274.patch.9745ad0a8216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359274#discussion_r1880051514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
> @@ -81,33 +82,37 @@ buildPythonPackage rec {
> [...]
> -    "test_resultset_repr_html_when_feedback_is_2"
> -    "test_resultset_repr_html_with_reduced_feedback"
> -    "test_invalid_operation_error"
> -    "test_resultset_config_autolimit_dict"
> -    # fails due to strict warnings
> -    "test_calling_legacy_plotting_functions_displays_warning"
> -  ];
> +  pytestFlagsArray = [ "-vvvv" ];

Should we set this all the time?
