From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: fix tests with qemu 9 without enabling ACPI
Date: Thu, 12 Dec 2024 17:43:55 +0000
Message-ID: <330164.rc1882618458@nixpkgs.nixlore.dev>
In-Reply-To: <330164.patch.aefe3b7281e6@nixpkgs.nixlore.dev>
References: <330164@nixpkgs.nixlore.dev> <330164.patch.aefe3b7281e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330164#discussion_r1882618458
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
> @@ -24,6 +24,13 @@ in stdenv.mkDerivation {
> [...]
>  
> +  patches = [
> +    (fetchurl {
> +      url = "https://github.com/wegank/solo5/commit/38bacb4155b54447dcbefff1fdc5260e5e6e31a7.patch";
> +      sha256 = "10dz4i1pvcdsv6pd9civipngfzs2k03wjaf65inh6jch1swm5r19";
> +    })
> +  ];
> +

```suggestion
```
Included in 0.9.0. I suppose the other change is still useful.
