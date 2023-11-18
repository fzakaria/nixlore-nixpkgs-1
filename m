From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geomet: 1.0.0 -> 1.1.0
Date: Sat, 18 Nov 2023 23:27:15 +0000
Message-ID: <268290.rc1398286592@nixpkgs.nixlore.dev>
In-Reply-To: <268290.patch.3b032f6dd4fa@nixpkgs.nixlore.dev>
References: <268290@nixpkgs.nixlore.dev> <268290.patch.3b032f6dd4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268290#discussion_r1398286592
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomet/default.nix b/pkgs/development/python-modules/geomet/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>      owner = "geomet";
>      repo = "geomet";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-dN0d6wu5FqL/5FQrpQn+wlyEvp52pa5dkxLu3j3bxnw=";
> +    hash = "sha256-YfI29925nffzRBMJb6Gm3muvlpwP3zSw2YJ2vWcf+Bo=";
>    };

```suggestion

  nativeBuildInputs = [
    setuptools
  ];

```
