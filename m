From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sat, 11 May 2024 11:01:57 +0000
Message-ID: <310821.rc1597426144@nixpkgs.nixlore.dev>
In-Reply-To: <310821.rc1597422692@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev> <310821.rc1597422692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821#discussion_r1597426144
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -50,12 +50,12 @@ let
> [...]
> -  version = "unstable-2022-04-11";
> +  version = "unstable-2023-10-02";
>  
>    src = fetchFromGitHub {
>      owner = "clementine-player";
>      repo = "Clementine";
> -    rev = "250024e117fbe5fae7c62b9c8e655d66412a6ed7";
> +    rev = "7b678f26e07faeeea7c3fc61d147c9693e29aa32";

It is the latest commit unless I did something wrong. Just bumping to the newest possible, as the package is running a non-release version anyway and the current commit is pretty outdated
