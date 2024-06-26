From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Wed, 26 Jun 2024 14:23:04 +0000
Message-ID: <320060.rc1654973827@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1654973827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -0,0 +1,93 @@
> [...]
> +        SystemCallFilter = [
> +          "@system-service"
> +          "@pkey"
> +        ];
> +        RestrictSUIDSGID = true;
> +        PrivateMounts = true;
> +        # System Call Filtering
> +        UMask = "0077";

```suggestion
        UMask = "0077";
```
that comment is wrong
