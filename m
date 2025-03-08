From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: 0.6.0 -> 0.7.1
Date: Sat, 08 Mar 2025 18:05:45 +0000
Message-ID: <385875.rc1986126635@nixpkgs.nixlore.dev>
In-Reply-To: <385875.patch.2f53307606dc@nixpkgs.nixlore.dev>
References: <385875@nixpkgs.nixlore.dev> <385875.patch.2f53307606dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385875#discussion_r1986126635
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -4,20 +4,19 @@
> [...]
>    pname = "lovely-injector";
>    inherit version;
> -  src = lovelyInjector;
> +  src = fetchFromGitHub {
> +    owner = "ethangreen-dev";
> +    repo = "lovely-injector";
> +    hash = "sha256-fzkuuu6pmvqeJa7qlX8jhtCLC4oYRLUm1hqHTRiYEX8=";
> +    tag = "v${version}";

```suggestion
    tag = "v${version}";
    hash = "sha256-fzkuuu6pmvqeJa7qlX8jhtCLC4oYRLUm1hqHTRiYEX8=";
```
Nit: Convention is to put tag before hash
