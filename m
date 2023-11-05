From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.urllib3: 2.0.6 -> 2.0.7
Date: Sun, 05 Nov 2023 09:42:23 +0000
Message-ID: <264917.rc1382532108@nixpkgs.nixlore.dev>
In-Reply-To: <264917.patch.3ee400a7e353@nixpkgs.nixlore.dev>
References: <264917@nixpkgs.nixlore.dev> <264917.patch.3ee400a7e353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264917#discussion_r1382532108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -68,29 +82,12 @@ buildPythonPackage rec {
> [...]
> -    ];
> -  };
> -
>    meta = with lib; {
> -    description = "Powerful, sanity-friendly HTTP client for Python";
> -    homepage = "https://github.com/shazow/urllib3";
> +    description = "Powerful, user-friendly HTTP client for Python";
> +    homepage = "https://docs.djangoproject.com/en/3.2/releases/3.2.23/";

Copy paste mistake.
