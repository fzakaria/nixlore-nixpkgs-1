From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 16:54:57 +0000
Message-ID: <387308.rc1981811390@nixpkgs.nixlore.dev>
In-Reply-To: <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981811390
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +let
> +  llvmPackages = llvmPackages_18;
> +in
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "roc";
> +  version = "alpha3";

```suggestion
  version = "0-alpha3";
  version = "3-alpha";
```
All package versions [*must* start with a digit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning). The suggestions above are only two possible ways to add a digit; feel free to change this to something else that starts with a digit.
