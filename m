From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 11:28:41 +0000
Message-ID: <382551.rc1989032273@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1988601447@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1988601447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1989032273
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -87,6 +87,9 @@ buildPythonPackage rec {
>        # https://github.com/Textualize/textual/issues/5449
>        "test_setting_unknown_language"
>        "test_update_highlight_query"
> +
> +      # Flaky, depends on CPU load
> +      "test_auto_refresh"
>      ]
>      ++ lib.optionals (pythonAtLeast "3.13") [

Thanks for the suggestion, I'll try to remove unnecessarily disabled test soon
