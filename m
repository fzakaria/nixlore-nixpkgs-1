From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Wed, 19 Feb 2025 15:37:18 +0000
Message-ID: <375229.rc1961912576@nixpkgs.nixlore.dev>
In-Reply-To: <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1961912576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    wrapGAppsHook4
> +    gobject-introspection
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +        --replace-fail "psutil==6.1.0" "psutil==6.1.1" \
> +        --replace-fail "evdev==1.7.1" "evdev==1.9.0"

```suggestion
      --replace-fail "psutil==6.1.0" "psutil==6.1.1" \
      --replace-fail "evdev==1.7.1" "evdev==1.9.0"
```
