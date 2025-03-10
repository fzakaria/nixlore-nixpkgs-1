From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratt: unstable-2023-02-12 -> 0-unstable-2025-03-10
Date: Mon, 10 Mar 2025 09:08:30 +0000
Message-ID: <388616.rc1986878157@nixpkgs.nixlore.dev>
In-Reply-To: <388616.rc1986805909@nixpkgs.nixlore.dev>
References: <388616@nixpkgs.nixlore.dev> <388616.rc1986805909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388616#discussion_r1986878157
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratt/package.nix b/pkgs/by-name/ra/ratt/package.nix
> @@ -2,24 +2,39 @@
> [...]
>    lib,
> +  scdoc,
> +  installShellFiles,
>  }:
>  buildGoModule rec {
>    pname = "ratt";
> -  version = "unstable-2023-02-12";
> +  version = "unstable-2025-03-10";

Thanks! Updated the version :)
