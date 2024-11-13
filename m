From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rattler-build: init at 0.29.0
Date: Wed, 13 Nov 2024 10:43:18 +0000
Message-ID: <355402.rc1839955637@nixpkgs.nixlore.dev>
In-Reply-To: <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
References: <355402@nixpkgs.nixlore.dev> <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355402#discussion_r1839955637
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rattler-build";
> +  version = "0.29.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "prefix-dev";
> +    repo = pname;

```suggestion
    repo = "rattler-build";
```
templating with `pname` is usually discouraged.
