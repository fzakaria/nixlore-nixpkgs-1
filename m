From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Thu, 11 Jul 2024 20:54:34 +0000
Message-ID: <310466.rc1674682883@nixpkgs.nixlore.dev>
In-Reply-To: <310466.patch.0979f40aeb6d@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev> <310466.patch.0979f40aeb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#discussion_r1674682883
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -1,15 +1,15 @@
>  { lib
>  , stdenv
>  , writers
> -, adoptopenjdk-jre-bin
> +, temurin-jre-bin-17

Would be much better to have this receive a `jre` parameter and set the desired version in `all-packages.nix`, but I think this is not the focus of this PR.
