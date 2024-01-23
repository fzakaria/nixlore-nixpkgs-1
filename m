From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] galerio: init at 1.2.0
Date: Tue, 23 Jan 2024 18:06:17 +0000
Message-ID: <283030.rc1463732190@nixpkgs.nixlore.dev>
In-Reply-To: <283030.patch.0f4169703e0c@nixpkgs.nixlore.dev>
References: <283030@nixpkgs.nixlore.dev> <283030.patch.0f4169703e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283030#discussion_r1463732190
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galerio/package.nix b/pkgs/by-name/ga/galerio/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "galerio";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dbrgn";
> +    repo = "galerio";
> +    rev = "v${version}";
> +    sha256 = "sha256-JR/YfMUs5IHBRr3uYqHXLNcr23YHyDvgH2y/1ip+2Y8=";

```suggestion
    hash = "sha256-JR/YfMUs5IHBRr3uYqHXLNcr23YHyDvgH2y/1ip+2Y8=";
```
