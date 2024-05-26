From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: 1.80 -> 1.81
Date: Sun, 26 May 2024 05:03:34 +0000
Message-ID: <307668.rc1615023693@nixpkgs.nixlore.dev>
In-Reply-To: <307668.rc1590038234@nixpkgs.nixlore.dev>
References: <307668@nixpkgs.nixlore.dev> <307668.rc1590038234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307668#discussion_r1615023693
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -1,22 +1,21 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "gyb";
> -  version = "1.80";
> -  format = "other";
> +  version = "1.81";
> +  pyproject = false;

I got the opposite impression from [the docs](https://github.com/NixOS/nixpkgs/blob/03d792fbdfc59fc813c7abb2fbad0dcc3b33a9d4/doc/languages-frameworks/python.section.md) but reverted this change anyway.
