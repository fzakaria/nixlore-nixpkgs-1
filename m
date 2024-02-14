From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: unpin go1.20
Date: Wed, 14 Feb 2024 15:56:16 +0000
Message-ID: <288799.rc1489709061@nixpkgs.nixlore.dev>
In-Reply-To: <288799.patch.86025874d5c3@nixpkgs.nixlore.dev>
References: <288799@nixpkgs.nixlore.dev> <288799.patch.86025874d5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288799#discussion_r1489709061
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -15,7 +15,7 @@ let
>      hash = "sha256-OQo21RHk0c+eARKrA2qB4NAWWanb94DOZm4b9lqDz8o=";
>    };
>  in
> -buildGo120Module {
> +buildGoModule {

New recommended way since https://github.com/NixOS/nixpkgs/pull/280843? 👀
