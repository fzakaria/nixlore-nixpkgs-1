From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Fri, 05 Jul 2024 12:16:09 +0000
Message-ID: <324659.rc1666737314@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1666533310@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1666533310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1666737314
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -156,8 +165,7 @@ goBuild ((lib.optionalAttrs enableRocm {
>    ] ++ lib.optionals (enableRocm || enableCuda) [
>      makeWrapper
>      autoAddDriverRunpath
> -  ] ++ lib.optionals stdenv.isDarwin
> -    metalFrameworks;
> +  ];

I think I should read the whole thread before I move on
