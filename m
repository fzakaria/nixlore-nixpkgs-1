From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 18 Sep 2024 18:47:52 +0000
Message-ID: <281331.rc1765545894@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1763329095@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1763329095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1765545894
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -112,6 +134,15 @@ def main() -> None:
>  
>      args = arg_parser.parse_args()
>  
> +    # print the info needed to update another Driver
> +    # TODO: properly escape these arguments

I guess it works then, yeah.

If you could send a JSON instead of a custom stream, that could also simplify the reading code, and make those parts of the program easier to correlate (i.e. when browsing with `grep` or similar)
