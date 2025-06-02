From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.craft-application: 4.10.0 -> 5.3.0
Date: Mon, 02 Jun 2025 20:06:13 +0000
Message-ID: <403264.rc2122052881@nixpkgs.nixlore.dev>
In-Reply-To: <403264.patch.8a5386533f1b@nixpkgs.nixlore.dev>
References: <403264@nixpkgs.nixlore.dev> <403264.patch.8a5386533f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403264#discussion_r2122052881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -69,7 +111,10 @@ python3Packages.buildPythonApplication rec {
>        responses
>        setuptools
>      ]
> -    ++ [ git ];
> +    ++ [
> +      cacert
> +      git

I think we can use `gitMinimal`.
