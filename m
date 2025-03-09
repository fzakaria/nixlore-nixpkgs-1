From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 13:53:55 +0000
Message-ID: <388391.rc1986329531@nixpkgs.nixlore.dev>
In-Reply-To: <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev> <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391#discussion_r1986329531
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  libpulseaudio,
> +}:
> +let
> +  version = "0.5.5";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "rsmixer";
> +  version = version;

```suggestion
  inherit version;
```
