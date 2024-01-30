From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Tue, 30 Jan 2024 07:01:57 +0000
Message-ID: <280874.rc1470677546@nixpkgs.nixlore.dev>
In-Reply-To: <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1470677546
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/kuyen-icons
> +    cp -r * $out/share/icons/kuyen-icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "A colourful flat theme designed for Plasma desktop";

```suggestion
    description = "A colourful flat theme designed for Plasma Desktop";
```
would be nice to have a consistent capitalization
