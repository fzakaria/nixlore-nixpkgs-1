From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stack-data: 0.2.0 -> 0.6.3
Date: Tue, 02 Apr 2024 09:33:18 +0000
Message-ID: <300816.rc1547496548@nixpkgs.nixlore.dev>
In-Reply-To: <300816.patch.9cb585ddf2bf@nixpkgs.nixlore.dev>
References: <300816@nixpkgs.nixlore.dev> <300816.patch.9cb585ddf2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300816#discussion_r1547496548
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stack-data/default.nix b/pkgs/development/python-modules/stack-data/default.nix
> @@ -1,55 +1,43 @@
> [...]
> -  format = "setuptools";
> +  version = "0.6.3";
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "alexmojaki";
>      repo = "stack_data";
>      rev = "v${version}";

Avoids branch/tags confusion. Helps with batch updates.

```suggestion
    rev = "refs/tags/v${version}";
```
