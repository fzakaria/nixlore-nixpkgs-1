From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heimdall-proxy: 0.15.7 -> 0.15.8
Date: Mon, 03 Mar 2025 14:25:39 +0000
Message-ID: <386724.rc1977607457@nixpkgs.nixlore.dev>
In-Reply-To: <386724.patch.daadaaca8e12@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev> <386724.patch.daadaaca8e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724#discussion_r1977607457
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

@drupol what's the correct way to define this stuff, binary is `heimdall` but since name already exist I have to rename the nix pkg to `heimdall-proxy`,

does `mainProgram` refers to the output bin? and does `pname` the name that appears on `https://search.nixos.org/packages`?
