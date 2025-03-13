From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyfunctional: 1.4.3 -> 1.5.0
Date: Thu, 13 Mar 2025 11:19:52 +0000
Message-ID: <388268.rc1993310278@nixpkgs.nixlore.dev>
In-Reply-To: <388268.patch.437d49704ad4@nixpkgs.nixlore.dev>
References: <388268@nixpkgs.nixlore.dev> <388268.patch.437d49704ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388268#discussion_r1993310278
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
> @@ -8,16 +8,16 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "EntilZha";
>      repo = "PyFunctional";
> -    tag = "v${version}";
> -    hash = "sha256-utUmHQw7Y5pQJkwuy8CbPnCrAd/esaf0n1Exr/trcRg=";
> +    rev = "6ed2e9a8a73d97141a8a7edab25e1aefadc256a3"; # missing tag

I was so confused by "missing tag" but wow they really just have no release notes too.
https://github.com/EntilZha/PyFunctional/issues/203
