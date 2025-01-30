From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.29.4 -> 3.30.0
Date: Thu, 30 Jan 2025 17:55:52 +0000
Message-ID: <378045.rc1936056953@nixpkgs.nixlore.dev>
In-Reply-To: <378045.patch.504b975121bb@nixpkgs.nixlore.dev>
References: <378045@nixpkgs.nixlore.dev> <378045.patch.504b975121bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378045#discussion_r1936056953
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
> @@ -25,10 +25,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>      repo = "sydbox";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-k7qh375SuonybwgECI9Bl898FFigVxJ4L174AUDxntk=";
> +    hash = "sha256-EbdJuJefFQaL6e+2AcsPF4eXin3ky+jlt4s68mSusoc=";
>    };
>  
> -  cargoHash = "sha256-iupVEo7ZEcKfPw3MbZoQqwWw9lKAbcFKeiLy+1DwXHU=";
> +  cargoHash = "sha256-HFrt8Hf8aSEybTf/k98OLcZmGeHnug9R/V7SRxk7vI8=";

Maybe already switch to `useFetchCargoVendor = true;`?
