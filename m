From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Fri, 12 Jul 2024 14:47:31 +0000
Message-ID: <310466.rc1676049011@nixpkgs.nixlore.dev>
In-Reply-To: <310466.rc1674682883@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev> <310466.rc1674682883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#discussion_r1676049011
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

Definitely not a blocker, I was just talking that it would be nicer.
