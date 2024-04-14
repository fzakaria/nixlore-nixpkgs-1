From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pace: init at 0.15.2
Date: Sun, 14 Apr 2024 11:37:59 +0000
Message-ID: <303997.rc1564645578@nixpkgs.nixlore.dev>
In-Reply-To: <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
References: <303997@nixpkgs.nixlore.dev> <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303997#discussion_r1564645578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pace/package.nix b/pkgs/by-name/pa/pace/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "pace-rs";
> +      repo = "pace";
> +      rev = "pace-rs-v${version}";
> +      hash = "sha256-gyyf4GGHIEdiAWvzKbaOApFikoh3RLWBCZUfJ0MjbIE=";
> +    };
> +
> +    cargoSha256 = "sha256-D7jxju2R0S5wAsK7Gd8W32t/KKFaDjLHNZ2X/OEuPtk=";

```suggestion
    cargoHash = "sha256-D7jxju2R0S5wAsK7Gd8W32t/KKFaDjLHNZ2X/OEuPtk=";
```
