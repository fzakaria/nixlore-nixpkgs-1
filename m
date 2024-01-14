From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-crontab: disable failing test
Date: Sun, 14 Jan 2024 23:22:06 +0000
Message-ID: <280766.rc1451823323@nixpkgs.nixlore.dev>
In-Reply-To: <280766.rc1451663859@nixpkgs.nixlore.dev>
References: <280766@nixpkgs.nixlore.dev> <280766.rc1451663859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280766#discussion_r1451823323
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
> @@ -37,6 +37,8 @@ buildPythonPackage rec {
>      "test_03_usage"
>      # AssertionError: 4 != 0
>      "test_19_frequency_at_month"
> +    # AssertionError: 48 != 24

Comment updated, thanks.
