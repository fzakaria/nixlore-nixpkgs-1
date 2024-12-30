From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.0.0 -> 3.0.1
Date: Mon, 30 Dec 2024 10:25:42 +0000
Message-ID: <369347.rc1899444593@nixpkgs.nixlore.dev>
In-Reply-To: <369347.patch.fde3e54c3a3d@nixpkgs.nixlore.dev>
References: <369347@nixpkgs.nixlore.dev> <369347.patch.fde3e54c3a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369347#discussion_r1899444593
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -32,7 +32,7 @@
>  }:
>  
>  let
> -  version = "3.0.0";
> +  version = "3.0.1";
>    webUiStatic = fetchurl {
>      url = "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-web-ui-${version}.tar.gz";
>      hash = "sha256-a3xyStDsutLjYIEm7t3WilmvO36eMHvd4pOtZYYsJCM=";

this needs updating too.
