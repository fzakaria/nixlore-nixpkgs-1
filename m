From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss-plugin-data-migration: init at unstable-2023-11-01
Date: Fri, 03 Jan 2025 13:11:34 +0000
Message-ID: <370519.rc1901773232@nixpkgs.nixlore.dev>
In-Reply-To: <370519.patch.38b33b8f42a6@nixpkgs.nixlore.dev>
References: <370519@nixpkgs.nixlore.dev> <370519.patch.38b33b8f42a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370519#discussion_r1901773232
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix b/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    install -D init.php $out/data_migration/init.php
> +  '';
> +
> +  meta = with lib; {
> +    description = "Plugin for TT-RSS to exports and imports *all* articles of a specific user via neutral format (JSON files in a ZIP archive)";
> +    # this plugin doesn't have a license file

```suggestion
    # this plugin doesn't have a license file
    license = licenses.unfree;
```
