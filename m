From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 24 Jul 2024 19:21:15 +0000
Message-ID: <325824.rc1690315812@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1689906066@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1689906066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1690315812
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "museum";
>  
>    src = fetchFromGitHub {
>      owner = "ente-io";
>      repo = "ente";
>      sparseCheckout = [ "server" ];
> -    rev = version;
> +    rev = "photos-v${version}";

fixed.
