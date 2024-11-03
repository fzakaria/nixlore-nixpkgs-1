From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlay: init at 0.6.0
Date: Sun, 03 Nov 2024 19:31:07 +0000
Message-ID: <324684.rc1827050702@nixpkgs.nixlore.dev>
In-Reply-To: <324684.patch.706960ceec6e@nixpkgs.nixlore.dev>
References: <324684@nixpkgs.nixlore.dev> <324684.patch.706960ceec6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324684#discussion_r1827050702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parlay/package.nix b/pkgs/by-name/pa/parlay/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Eo5MgdISiwbaJFg5XHAwe5x3D8GmgzswYmcUG4gvaQk=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Enriches SBOMs with data from third party services ";

```suggestion
    description = "Enriches SBOMs with data from third party services";
```
