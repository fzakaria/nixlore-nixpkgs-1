From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 23.02.6.1 -> 23.02.7.1
Date: Fri, 15 Dec 2023 01:35:17 +0000
Message-ID: <274301.rc1427462630@nixpkgs.nixlore.dev>
In-Reply-To: <274301.patch.9ec60b1f5ff6@nixpkgs.nixlore.dev>
References: <274301@nixpkgs.nixlore.dev> <274301.patch.9ec60b1f5ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274301#discussion_r1427462630
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      repo = "slurm";
>      # The release tags use - instead of .
>      rev = "${pname}-${builtins.replaceStrings ["."] ["-"] version}";
> -    sha256 = "sha256-azgGM4qfS0xtUaiGfXtu8MNYdgpZRUfx+zBgAAlmt6g=";
> +    sha256 = "sha256-0u96KnEahx7noA8vQEkC1f+hv4d3NGPmnof9G7bA7Oc=";

```suggestion
    hash = "sha256-0u96KnEahx7noA8vQEkC1f+hv4d3NGPmnof9G7bA7Oc=";
```
