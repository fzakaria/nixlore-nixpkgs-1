From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heimdall-proxy: 0.15.7 -> 0.15.8
Date: Mon, 03 Mar 2025 14:27:40 +0000
Message-ID: <386724.rc1977610895@nixpkgs.nixlore.dev>
In-Reply-To: <386724.rc1977607457@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev> <386724.rc1977607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724#discussion_r1977610895
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -38,6 +38,6 @@ buildGo124Module {
>      homepage = "https://dadrus.github.io/heimdall";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ albertilagan ];
> -    mainProgram = "heimdall-proxy";
> +    mainProgram = "heimdall";

Base on [fluxcd](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/fl/fluxcd/package.nix#L71) it seems to be correct, but want to make sure,
