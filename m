From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vym: update
Date: Sun, 14 Jan 2024 06:16:00 +0000
Message-ID: <277540.rc1451664330@nixpkgs.nixlore.dev>
In-Reply-To: <277540.rc1451604104@nixpkgs.nixlore.dev>
References: <277540@nixpkgs.nixlore.dev> <277540.rc1451604104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277540#discussion_r1451664330
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
> @@ -14,15 +14,17 @@
> [...]
> +  version = "2.9.26";
>  
>    src = fetchFromGitHub {
>      owner = "insilmaril";
>      repo = "vym";
> -    rev = "89f50bcba953c410caf459b0a4bfbd09018010b7"; # not tagged yet (why??)
> -    hash = "sha256-xMXvc8gt3nfKWbU+WoS24wCUTGDQRhG0Q9m7yDhY5/w=";
> +    rev = "v${finalAttrs.version}";

Thanks for the link to that PR :eyes:
