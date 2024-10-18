From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Fri, 18 Oct 2024 13:09:04 +0000
Message-ID: <349233.rc1806466922@nixpkgs.nixlore.dev>
In-Reply-To: <349233.rc1806424708@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev> <349233.rc1806424708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#discussion_r1806466922
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -30,13 +30,13 @@ let
> [...]
>      owner = "eclipse";
>      repo = "mosquitto";
>      rev = "v${version}";
> -    hash = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
> +    hash = "sha256-oZo6J6mxMC05jJ8RXIunOMB3kptA6FElchKlg4qmuQ8=";
>    };
>  
>    patches = lib.optionals stdenv.hostPlatform.isDarwin [

If you revert to the hash `sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=` you are building 2.0.18. That is why I am asking if 2.0.19 builds. Then we will know what upstream version introduced the problem.
