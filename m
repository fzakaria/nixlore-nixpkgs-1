From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pandas: 2.1.0 -> 2.1.1
Date: Mon, 23 Oct 2023 10:27:42 +0000
Message-ID: <262896.rc1368455386@nixpkgs.nixlore.dev>
In-Reply-To: <262896.patch.fd09fc5776e7@nixpkgs.nixlore.dev>
References: <262896@nixpkgs.nixlore.dev> <262896.patch.fd09fc5776e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262896#discussion_r1368455386
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -65,16 +65,16 @@
> [...]
>      owner = "pandas-dev";
>      repo = "pandas";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-QwMW/qc1n51DaVhUnIaG0bdOvDitvvPh6ftoDawiYlc=";
> +    hash = "sha256-6SgW4BtO7EFnS8P8LL4AGk5EdPwOQ0+is0wXgqsm9w0=";
>    };
>  
>    patches = [

Drop the patch here as well.
