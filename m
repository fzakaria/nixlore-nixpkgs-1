From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sat, 11 May 2024 11:16:01 +0000
Message-ID: <310821.rc1597427862@nixpkgs.nixlore.dev>
In-Reply-To: <310821.rc1597422692@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev> <310821.rc1597422692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821#discussion_r1597427862
X-GitHub-Login: eclairevoyant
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

latest commit is from last week: https://github.com/clementine-player/Clementine
