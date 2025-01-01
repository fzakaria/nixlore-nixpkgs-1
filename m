From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elf2uf2-rs: 2.0.0 -> 2.1.1
Date: Wed, 01 Jan 2025 11:17:09 +0000
Message-ID: <368805.rc1900375999@nixpkgs.nixlore.dev>
In-Reply-To: <368805.patch.963ab09401a2@nixpkgs.nixlore.dev>
References: <368805@nixpkgs.nixlore.dev> <368805.patch.963ab09401a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368805#discussion_r1900375999
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elf2uf2-rs/package.nix b/pkgs/by-name/el/elf2uf2-rs/package.nix
> @@ -1,33 +1,38 @@
> [...]
> +  fetchCrate,
> +  pkg-config,
> +  udev,
> +}:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "elf2uf2-rs";
>    version = "2.0.0";

```suggestion
  version = "2.1.1";
```
Everything else LGTM
