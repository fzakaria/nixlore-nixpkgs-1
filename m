From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Thu, 03 Apr 2025 18:37:57 +0000
Message-ID: <395804.rc2027549441@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2027549441
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -10,27 +11,25 @@
> [...]
> -  packageJSON = ./package.json;
> -
>    installPhase = ''
>      mkdir -p $out/bin
>      cp -r * $out
>    '';
> -
> +  # Can't update newer versions currently because newer versions require yarn-berry, and it's not in nixpkgs, yet.

It's probably better to put this over `src`, which is more visible than here
