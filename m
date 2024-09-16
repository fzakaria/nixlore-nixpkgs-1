From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotter: 0.13.2-unstable-2024-08-02 -> 0.13.3
Date: Mon, 16 Sep 2024 17:06:05 +0000
Message-ID: <335357.rc1761529052@nixpkgs.nixlore.dev>
In-Reply-To: <335357.rc1761487310@nixpkgs.nixlore.dev>
References: <335357@nixpkgs.nixlore.dev> <335357.rc1761487310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335357#discussion_r1761529052
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotter/package.nix b/pkgs/by-name/do/dotter/package.nix
> @@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
>      hash = "sha256-8/drsrJq8mfrWvTCcNX0eoPHzywxQNuyRdxQE/zb8lA=";
>    };
>  
> -  cargoHash = "sha256-+LBmswq2mvM0hb6wwCQMxL+C/TdpRGZQGufgsqC1KSQ=";
> +  cargoHash = "sha256-nJyAv79olqbhCJZ/ZK/hBaUl/MEpRDb5uQu7bFXcZp8=";

```nix
  src = fetchFromGitHub {
    owner = "SuperCuber";
    repo = "dotter";
    rev = "v${version}";
    hash = "sha256-7YExvmuliTL9oagXNUtZ7ZOPyELcS+igK1tXdhG0kQk=";
  };

  cargoHash = "sha256-LEOORHD0j+HVl/fB9Q2xVZ2AxZKsPE5SeOS1ZsKwTSo=";
```
