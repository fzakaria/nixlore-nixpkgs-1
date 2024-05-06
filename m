From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:57:32 +0000
Message-ID: <309586.rc1591215422@nixpkgs.nixlore.dev>
In-Reply-To: <309586.rc1591171997@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.rc1591171997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591215422
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
> @@ -1,70 +1,75 @@
> [...]
> +    biom-format
>    ];
>  
> -  # cython package not included for tests
> -  doCheck = false;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    coverage

Removed, no issues
