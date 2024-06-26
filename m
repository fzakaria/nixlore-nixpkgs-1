From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Wed, 26 Jun 2024 17:39:32 +0000
Message-ID: <287565.rc1655283677@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1655283677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +
> +  npmDepsHash = "sha256-eHHK30lZnF9As2NFXCHwoEKrfHI5vyo12OWyDDHdsYM=";
> +  makeCacheWritable = true;
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  meta = with lib; {
> +    description = "The backend of pingvin-share, a self-hosted file sharing platform and an alternative for WeTransfer.";

```suggestion
    description = "Backend of pingvin-share, a self-hosted file sharing platform and an alternative for WeTransfer";
```
