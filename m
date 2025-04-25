From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: init at 0.4.0-unstable-2025-04-22
Date: Fri, 25 Apr 2025 21:10:13 +0000
Message-ID: <401856.rc2060886925@nixpkgs.nixlore.dev>
In-Reply-To: <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
References: <401856@nixpkgs.nixlore.dev> <401856.patch.c757cf785a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401856#discussion_r2060886925
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "0.4.0-unstable-2025-04-22";
> +  rev = "fd257ed74c9df42e5b6d14d3c6a283f557f61666";
> +  sha256 = "sha256-jMDLfiwkUme2bxE+ZEtUoNMwZ7GuGGzCV2dH1V87YtQ=";
> +
> +  src = fetchFromGitHub {
> +    owner = "tulir";
> +    repo = "gomuks";
> +    inherit rev sha256;

```suggestion
    rev = "fd257ed74c9df42e5b6d14d3c6a283f557f61666";
    hash = "sha256-jMDLfiwkUme2bxE+ZEtUoNMwZ7GuGGzCV2dH1V87YtQ=";
```
