From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 02:10:08 +0000
Message-ID: <348876.rc1802235394@nixpkgs.nixlore.dev>
In-Reply-To: <348876.rc1802212018@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.rc1802212018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802235394
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -1,22 +1,25 @@
> [...]
>  
>  let
>    version = "2.6.0";
>    src = fetchFromGitHub {
>      owner = "russellbanks";
>      repo = "Komac";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";

> And this change was looks applied in non related commit [a2e7685](https://github.com/NixOS/nixpkgs/commit/a2e768522a3b3f64bee31fac7664361d2eb1da79)

I will put in into a separate commit.
