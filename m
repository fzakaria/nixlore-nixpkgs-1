From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:00:34 +0000
Message-ID: <290743.rc1503222214@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.7258d472bcd8@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.7258d472bcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503222214
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/Cargo.toml b/pkgs/test/nixpkgs-check-by-name/Cargo.toml
> @@ -15,7 +15,9 @@ lazy_static = "1.4.0"
> [...]
>  rowan = "0.15.11"
> +indoc = "2.0.4"
> +relative-path = "1.9.2"
> +textwrap = "0.16.1"
>  
>  [dev-dependencies]
>  temp-env = "0.3.5"
> -indoc = "2.0.4"

Note for myself: this is no longer a dev dependency because it's being used to write some error messages in NixpkgsProblem.
