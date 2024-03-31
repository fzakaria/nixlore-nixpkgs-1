From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aranym: init at 1.1.0
Date: Sun, 31 Mar 2024 19:22:35 +0000
Message-ID: <300370.rc1545788994@nixpkgs.nixlore.dev>
In-Reply-To: <300370.patch.42b731c4f9c4@nixpkgs.nixlore.dev>
References: <300370@nixpkgs.nixlore.dev> <300370.patch.42b731c4f9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300370#discussion_r1545788994
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    SDL2
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "https://aranym.github.io";
> +    description = " Atari Running on Any Machine";

```suggestion
    description = "Atari Running on Any Machine";
```
nit: Extra whitespace here.
