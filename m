From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Mon, 05 Aug 2024 06:22:09 +0000
Message-ID: <284361.rc1703596715@nixpkgs.nixlore.dev>
In-Reply-To: <284361.rc1703252224@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.rc1703252224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703596715
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    colormath
> +  ];
> +
> +  pythonImportsCheck = [ "spectra" ];
> +
> +  meta = with lib; {

> These are coming as a default from nix-init FYI. So if they're bad practice, maybe we should open up an issue there to remove them.

nix-init is not an official Nix project, and it is not maintained very well unfortunately:

https://github.com/nix-community/nix-init/pull/292
