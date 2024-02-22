From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Thu, 22 Feb 2024 20:01:44 +0000
Message-ID: <289701.rc1499872441@nixpkgs.nixlore.dev>
In-Reply-To: <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1499872441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logiops/package.nix b/pkgs/by-name/lo/logiops/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DLOGIOPS_VERSION=${oldAttrs.version}"
> +    "-DDBUS_SYSTEM_POLICY_INSTALL_DIR=${placeholder "out"}/share/dbus-1/system.d"
> +  ];
> +
> +  patches = [ ./pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch ];

```suggestion
```
