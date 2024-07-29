From: "IldenH" <IldenH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radio-cli: init at 2.3.1
Date: Mon, 29 Jul 2024 19:18:17 +0000
Message-ID: <330817.rc1695747416@nixpkgs.nixlore.dev>
In-Reply-To: <330817.patch.46cfae29076f@nixpkgs.nixlore.dev>
References: <330817@nixpkgs.nixlore.dev> <330817.patch.46cfae29076f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330817#discussion_r1695747416
X-GitHub-Login: IldenH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-cli/package.nix b/pkgs/by-name/ra/radio-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "radio-cli";
> +  version = "2.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "margual56";
> +    repo = "radio-cli";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
