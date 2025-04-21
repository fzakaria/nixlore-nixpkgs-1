From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Mon, 21 Apr 2025 07:08:21 +0000
Message-ID: <399938.rc2052055029@nixpkgs.nixlore.dev>
In-Reply-To: <399938.rc2051898787@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.rc2051898787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2052055029
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -5,43 +5,48 @@
> [...]
> -  cargoHash = "sha256-LBigtb8kYAgPb4X+L0a/mzPLPEUk5aEHigZuI4Y8N+k=";
> +  cargoHash = "sha256-yukwNx0CwVJV5RIXCVxQdjUjgmd4YtKITzzR1NAKZiY=";
>  
>    nativeBuildInputs = [
>      installShellFiles
>      pkg-config
> +    clang
> +    git

 suppose I’ll leave only `git` in `nativeCheckInputs` then.
