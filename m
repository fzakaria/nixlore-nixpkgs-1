From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Wed, 25 Dec 2024 04:01:38 +0000
Message-ID: <367583.rc1897085055@nixpkgs.nixlore.dev>
In-Reply-To: <367583.patch.f99b8d30f3e0@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev> <367583.patch.f99b8d30f3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#discussion_r1897085055
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-Gt8TJ6VTvpqtpQuD4WYN45/gccfgnw13sKeMqHboTm8=";
> +
> +  # Integration tests do not run in Nix build environment due to needing to
> +  # create and build Cargo workspaces.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Cargo command to work with Nintendo 3DS project binaries. Based on cargo-psp.";

Descriptions should not be complete sentences and should be phrases that fill the blank in "\<package> is a/an/the ____"
```suggestion
    description = "Cargo command to work with Nintendo 3DS project binaries";
```
