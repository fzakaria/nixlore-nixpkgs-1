From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Mon, 23 Oct 2023 10:04:39 +0000
Message-ID: <262839.rc1368426085@nixpkgs.nixlore.dev>
In-Reply-To: <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1368426085
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -76,6 +76,14 @@ def main() -> None:
> [...]
>      )
> +    arg_parser.add_argument(
> +        "--global-timeout",
> +        type=int,
> +        metavar="GLOBAL_TIMEOUT",
> +        action=EnvDefault,
> +        envvar="globalTimeout",
> +        help="Global timeout in seconds to arm for the whole test",

```suggestion
        help="Timeout in seconds for the whole test",
```
