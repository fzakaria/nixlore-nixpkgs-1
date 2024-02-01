From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Thu, 01 Feb 2024 23:33:03 +0000
Message-ID: <280874.rc1475303978@nixpkgs.nixlore.dev>
In-Reply-To: <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1475303978
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/icons/kuyen-icons
> +    cp -r * $out/share/icons/kuyen-icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "A colourful flat theme designed for Plasma Desktop";
> +    homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";

```suggestion
    homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
    changelog = "https://gitlab.com/froodo_alexis/kuyen-icons/-/releases";
```
