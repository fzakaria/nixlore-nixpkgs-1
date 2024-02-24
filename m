From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.lxml-stubs: 0.4.0 -> 0.5.1
Date: Sat, 24 Feb 2024 20:49:33 +0000
Message-ID: <290694.rc1501696016@nixpkgs.nixlore.dev>
In-Reply-To: <290694.patch.3240619b686d@nixpkgs.nixlore.dev>
References: <290694@nixpkgs.nixlore.dev> <290694.patch.3240619b686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290694#discussion_r1501696016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml-stubs/default.nix b/pkgs/development/python-modules/lxml-stubs/default.nix
> @@ -9,27 +9,34 @@
> [...]
> -  version = "0.4.0";
> +  version = "0.5.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "lxml";
>      repo = "lxml-stubs";
> -    rev = version;

What's wrong with this?
