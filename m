From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 01:08:50 +0000
Message-ID: <368404.rc1898169440@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898169440
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  ];
> +
> +  zigCheckFlags = final.zigBuildFlags;
> +
> +  outputs = [
> +    "out"
> +    "terminfo"
> +    "shell_integration"

```suggestion
```
I can't find this anywhere else in Nixpkgs except in `kitty` (`rg -l shell_integration pkgs/**.nix`)...and really I'm not sure why we would ever split it? This output is not even 50kb and installed by default anyways; it just feels like pointless complication
