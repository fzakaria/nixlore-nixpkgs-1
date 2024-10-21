From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Mon, 21 Oct 2024 06:22:01 +0000
Message-ID: <349233.rc1808166470@nixpkgs.nixlore.dev>
In-Reply-To: <349233.rc1807086974@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev> <349233.rc1807086974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#discussion_r1808166470
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -30,24 +30,15 @@ let
> [...]
>      repo = "mosquitto";
>      rev = "v${version}";
> -    hash = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
> +    hash = "sha256-oZo6J6mxMC05jJ8RXIunOMB3kptA6FElchKlg4qmuQ8=";
>    };
>  
> -  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> -    (fetchpatch {

Done
