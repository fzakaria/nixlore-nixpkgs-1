From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bic: 1.0.0 -> 1.0.0-unstable-2022-02-16
Date: Wed, 14 May 2025 11:45:53 +0000
Message-ID: <406994.rc2088746234@nixpkgs.nixlore.dev>
In-Reply-To: <406994.patch.8c28996bad55@nixpkgs.nixlore.dev>
References: <406994@nixpkgs.nixlore.dev> <406994.patch.8c28996bad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406994#discussion_r2088746234
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
> @@ -8,41 +8,46 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "hexagonal-sun";
>      repo = "bic";
> -    rev = "v${version}";
> -    sha256 = "1ws46h1ngzk14dspmsggj9535yl04v9wh8v4gb234n34rdkdsyyw";
> +    rev = "b224d2776fdfe84d02eb96a21880a9e4ceeb3065";
> +    sha256 = "sha256-6na7/kCXhHN7utbvXvTWr3QG4YhDww9AkilyKf71HlM=";

I think this is a good time to change `sha256` -> `hash`, although non-blocking
