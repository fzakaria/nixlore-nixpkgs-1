From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Mon, 05 Aug 2024 16:44:40 +0000
Message-ID: <331823.rc1704388771@nixpkgs.nixlore.dev>
In-Reply-To: <331823.patch.06e2f97745d6@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.patch.06e2f97745d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1704388771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rm -R $out/share $out/storage $out/bootstrap/cache $out/node_modules
> +    ln -s ${dataDir}/storage $out/storage
> +    ln -s ${dataDir}/cache $out/bootstrap/cache
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/firefly-iii/data-importer/releases/tag/v${version}";
> +    description = "The Firefly III Data Importer can import data into Firefly III.";

```suggestion
    description = "Firefly III Data Importer can import data into Firefly III";
```
