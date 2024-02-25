From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the filtile layout manager.
Date: Sun, 25 Feb 2024 02:00:16 +0000
Message-ID: <291251.rc1501727691@nixpkgs.nixlore.dev>
In-Reply-To: <291251.patch.f0c5964c6f39@nixpkgs.nixlore.dev>
References: <291251@nixpkgs.nixlore.dev> <291251.patch.f0c5964c6f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291251#discussion_r1501727691
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/river-filtile/default.nix b/pkgs/applications/misc/river-filtile/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "A layout manager for the River window manager.";
> +    homepage = "https://github.com/pkulak/filtile";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;

```suggestion
```
