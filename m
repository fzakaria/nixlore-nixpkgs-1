From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Wed, 05 Feb 2025 19:03:59 +0000
Message-ID: <379331.rc1943520715@nixpkgs.nixlore.dev>
In-Reply-To: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1943520715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      rofi
> +    ]
> +    ++ lib.optionals (backend == "wayland") [
> +      rofi-wayland
> +    ]
> +  );
> +
> +  fixupPhase = ''

```suggestion
  postFixup = ''
```
lets not override things
