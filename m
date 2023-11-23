From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloaty: 1.1 -> unstable-2023-11-06
Date: Thu, 23 Nov 2023 21:54:15 +0000
Message-ID: <268380.rc1403757083@nixpkgs.nixlore.dev>
In-Reply-To: <268380.rc1403158218@nixpkgs.nixlore.dev>
References: <268380@nixpkgs.nixlore.dev> <268380.rc1403158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268380#discussion_r1403757083
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bloaty/default.nix b/pkgs/development/tools/bloaty/default.nix
> @@ -1,14 +1,15 @@
> [...]
>      owner = "google";
>      repo = "bloaty";
> -    rev = "v${version}";
> -    sha256 = "1556gb8gb8jwf5mwxppcqz3mp269b5jhd51kj341iqkbn27zzngk";
> +    # no version since 1.1 in 2020
> +    rev = "16f9fe54d9cd0e9abe1d25fc1a9b44c214cfaa9f";
> +    hash = "sha256-w855aSLzzvuUWjAU9zOKuZTNGLZiEKMJYjVGejH48xQ=";
>      fetchSubmodules = true;

This was quite some work..But yes, it seems possible
