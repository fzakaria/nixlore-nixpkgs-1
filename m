From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rana: init at 0.5.4
Date: Wed, 10 Jul 2024 15:36:13 +0000
Message-ID: <325911.rc1672529710@nixpkgs.nixlore.dev>
In-Reply-To: <325911.patch.0d6250a604ec@nixpkgs.nixlore.dev>
References: <325911@nixpkgs.nixlore.dev> <325911.patch.0d6250a604ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325911#discussion_r1672529710
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rana/package.nix b/pkgs/by-name/ra/rana/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rana";
> +  version = "0.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "grunch";
> +    repo = pname;

```suggestion
    repo = "rana";
```
