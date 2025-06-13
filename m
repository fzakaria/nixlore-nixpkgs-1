From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Fri, 13 Jun 2025 18:17:23 +0000
Message-ID: <390485.rc2145757764@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2145757764
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -48,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>      nlohmann_json
>    ];
>  
> -  propagatedBuildInputs =
> -    [ abseil-cpp ]
> -    ++ lib.optionals enableGrpc [
> +  propagatedBuildInputs = lib.optionals enableGrpc [

There is a nixfmt error (which I introduced via a previous suggestion). Otherwise it looks good to me.
