From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Fri, 08 Aug 2025 06:06:13 +0000
Message-ID: <411007.rc2262016687@nixpkgs.nixlore.dev>
In-Reply-To: <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2262016687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  {
> +    pname = name;
> +    inherit src version;
> +    nativeBuildInputs = [
> +      pkg-config
> +    ];
> +    PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +    cargoHash = "sha256-VyjntXsb1FUNguJFEmaZmjeCUHPMHMDICTTMDwExNBI=";

```suggestion

  cargoHash = "sha256-WhSeNukPjgM7Cy8LWi/s1YGa5/UxsFU1NGL7vIUlU58=";

```

Cargo hash changed for some reason.
