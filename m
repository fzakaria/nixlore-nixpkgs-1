From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drbd driver: 9.2.7 -> 9.2.8
Date: Sun, 21 Apr 2024 17:56:13 +0000
Message-ID: <305563.rc1573869423@nixpkgs.nixlore.dev>
In-Reply-To: <305563.patch.e475ed648e5d@nixpkgs.nixlore.dev>
References: <305563@nixpkgs.nixlore.dev> <305563.patch.e475ed648e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305563#discussion_r1573869423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "drbd-${version}-${kernel.version}";
> -  version = "9.2.7";
> +  version = "9.2.8";
>  
>    src = fetchurl {
>      url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${version}.tar.gz";
> -    sha256 = "1355ns10z0fjgqsdpf09qfy01j8lg2n7zy4kclmar3s798n3mh56";
> +    sha256 = "0wrbxnaky0vdva7dnpmxwamliw3nhr9f20gp5bqbwscwzfabb8if";

```suggestion
    hash = "sha256-LqK1lPucab7wKvcB4VKGdvBIq+K9XtuO2m0DP5XtK3M=";
```
