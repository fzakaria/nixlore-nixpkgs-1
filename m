From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 21:02:11 +0000
Message-ID: <273383.rc1421815849@nixpkgs.nixlore.dev>
In-Reply-To: <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421815849
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "wl-gammarelay-rs";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "maxverevkin";

No reason to not use proper capitalisation here.
```suggestion
    owner = "MaxVerevkin";
```
