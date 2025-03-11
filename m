From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Tue, 11 Mar 2025 12:15:12 +0000
Message-ID: <382551.rc1989122906@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1989038190@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1989038190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1989122906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -1,30 +1,29 @@
> [...]
> -  nativeBuildInputs = [
> +  build-system = [
>      poetry-core
>      hatchling
>    ];
>  
> -  pythonRelaxDeps = true;
> +  # pythonRelaxDeps = true;

Yes indeed!
