From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-calculator: init at 0-unstable-2024-09-07
Date: Tue, 24 Dec 2024 05:21:56 +0000
Message-ID: <340725.rc1896403994@nixpkgs.nixlore.dev>
In-Reply-To: <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
References: <340725@nixpkgs.nixlore.dev> <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340725#discussion_r1896403994
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-calculator/package.nix b/pkgs/by-name/co/cosmic-calculator/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  buildInputs = [
> +    wayland
> +    libxkbcommon
> +  ];
> +
> +  dontUseJustBuild = true;
> +

Also disable `just` check.
```suggestion
  dontUseJustBuild = true;
  dontUseJustCheck = true;
```
