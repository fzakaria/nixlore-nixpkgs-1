From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos: add passthru.tests.version and updateScript
Date: Mon, 11 Nov 2024 14:53:34 +0000
Message-ID: <354982.rc1836802677@nixpkgs.nixlore.dev>
In-Reply-To: <354982.rc1836764887@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev> <354982.rc1836764887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982#discussion_r1836802677
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
> @@ -17,6 +20,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      inherit version;
> +
> +      package = typos;
> +      command = "typos --version";
> +    };

Thank you for the polite response :pray: I agreed and applied your suggestion in https://github.com/NixOS/nixpkgs/pull/354982/commits/1f983dbc47767a90b62f4e64fae6284d8b75a3ab
