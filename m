From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Wed, 26 Jun 2024 17:39:03 +0000
Message-ID: <287565.rc1655283112@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1655283112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/frontend.nix b/pkgs/servers/pingvin-share/frontend.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  npmDepsHash = "sha256-CrdM/VBlxs+fBkrMDjInSDOu/jZ3EWHp1SMfY6yYUmk=";
> +  makeCacheWritable = true;
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  meta = with lib; {
> +    description = "The frontend of pingvin-share, a self-hosted file sharing platform and an alternative for WeTransfer.";

```suggestion
    description = "Frontend of pingvin-share, a self-hosted file sharing platform and an alternative for WeTransfer";
```
