From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 21:05:39 +0000
Message-ID: <273383.rc1421816399@nixpkgs.nixlore.dev>
In-Reply-To: <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421816399
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-TDP5RC7B7/ldpK22WsmXd6fSl2rHtvG0hP9NYzoEVYo=";
> +
> +  nativeBuildInput = [stdenv.cc];
> +
> +  meta = {
> +    description = "A simple program that provides DBus interface to control display temperature and brightness under wayland without flickering.";

https://github.com/NixOS/nixpkgs/blob/8f4970162be52371060978d7436451ea77a24f28/pkgs/README.md#meta-attributes
```suggestion
    description = "A simple program that provides DBus interface to control display temperature and brightness under wayland without flickering";
```
