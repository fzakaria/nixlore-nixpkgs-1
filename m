From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heimdall-proxy: 0.15.7 -> 0.15.8
Date: Mon, 03 Mar 2025 15:07:06 +0000
Message-ID: <386724.rc1977680241@nixpkgs.nixlore.dev>
In-Reply-To: <386724.rc1977607457@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev> <386724.rc1977607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724#discussion_r1977680241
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

As I mentioned it's the same case as [fluxcd](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/fl/fluxcd/package.nix) no?
