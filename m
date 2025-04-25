From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cwcwidth: fix on darwin, cleanup
Date: Fri, 25 Apr 2025 15:23:57 +0000
Message-ID: <401781.rc2060452329@nixpkgs.nixlore.dev>
In-Reply-To: <401781.rc2060440694@nixpkgs.nixlore.dev>
References: <401781@nixpkgs.nixlore.dev> <401781.rc2060440694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401781#discussion_r2060452329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwcwidth/default.nix b/pkgs/development/python-modules/cwcwidth/default.nix
> @@ -1,49 +1,56 @@
> [...]
>      cython
>      setuptools
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    # writableTmpDirAsHomeHook

My bad, removed.
