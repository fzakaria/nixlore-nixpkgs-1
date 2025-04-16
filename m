From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferrishot: init at 0.1.0
Date: Wed, 16 Apr 2025 16:41:54 +0000
Message-ID: <399006.rc2047333027@nixpkgs.nixlore.dev>
In-Reply-To: <399006.patch.806ff157c6e2@nixpkgs.nixlore.dev>
References: <399006@nixpkgs.nixlore.dev> <399006.patch.806ff157c6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399006#discussion_r2047333027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferrishot/package.nix b/pkgs/by-name/fe/ferrishot/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-NPReNHKOS4PQIt2lmY5w19lVHPDjznR9gv5vHDXyqaI=";
> +
> +  nativeBuildInputs =
> +    [
> +      makeWrapper
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

I think there is no proven adding this all the time but fine as it is, too
