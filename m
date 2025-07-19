From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.19 -> 0.15.2
Date: Sat, 19 Jul 2025 16:47:37 +0000
Message-ID: <424156.rc2217371627@nixpkgs.nixlore.dev>
In-Reply-To: <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev> <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156#discussion_r2217371627
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -57,15 +65,28 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      pname
> +      version
> +      src
> +      patches
> +      ;
>      fetcherVersion = 1;
> -    hash = "sha256-5NtfstUuIYyntt09Mu9GAFAOImfO6VMmJ7g15kvGaLE=";
> +    hash = "sha256-ieCejiVwqtQLDLfjJumj6OF9I+Y6chQE8ATU1PLTzeo=";

```suggestion
    hash = if stdenv.hostPlatform.isDarwin then "sha256-XdAC+t1Aax6nSo2tbRSxA8aUR3QbHO09DuNZ5TMriHA=" else "sha256-ieCejiVwqtQLDLfjJumj6OF9I+Y6chQE8ATU1PLTzeo=";
```
