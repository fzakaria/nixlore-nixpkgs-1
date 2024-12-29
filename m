From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 13:00:42 +0000
Message-ID: <368924.rc1899127086@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899127086
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    description = "NDI Software Developer Kit";
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"
> +      "aarch64-linux"
> +      "armv7l-linux"
> +    ];
> +    hydraPlatforms = [ ];

```suggestion
```
Hydra will never build this anyway, since it's `unfree`.
