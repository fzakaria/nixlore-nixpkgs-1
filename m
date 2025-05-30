From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Fri, 30 May 2025 07:02:19 +0000
Message-ID: <412257.rc2115269120@nixpkgs.nixlore.dev>
In-Reply-To: <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2115269120
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cargoHash = "sha256-6FQDpL74h13eughrB+ZDnWQ3zb2XDRwe/TtOYY4PK9I=";
> +
> +  doCheck = false;
> +
> +  meta = {
> +    mainProgram = "protonup-rs";
> +    description = "A Rust app to Install and Update GE-Proton for Steam, and Wine-GE for Lutris";

Style (see [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description))
```suggestion
    description = "Rust app to install and update GE-Proton for Steam, and Wine-GE for Lutris";
```
