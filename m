From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imposm: init at 0.12.0
Date: Wed, 08 May 2024 14:57:49 +0000
Message-ID: <309062.rc1594187283@nixpkgs.nixlore.dev>
In-Reply-To: <309062.patch.60c34eeaebd2@nixpkgs.nixlore.dev>
References: <309062@nixpkgs.nixlore.dev> <309062.patch.60c34eeaebd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309062#discussion_r1594187283
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imposm/package.nix b/pkgs/by-name/im/imposm/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  # requires network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Imposm imports OpenStreetMap data into PostGIS";
> +    homepage = "https://imposm.org/";

```suggestion
    homepage = "https://imposm.org/";
    changelog = "https://github.com/omniscale/imposm3/releases/tag/${src.rev}";
```
Adding `meta.changelog` is useful for future updates.
