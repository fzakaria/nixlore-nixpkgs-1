From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Make it possible to set alternative LS_COLORS
Date: Wed, 12 Mar 2025 20:48:16 +0000
Message-ID: <389316.rc1992267642@nixpkgs.nixlore.dev>
In-Reply-To: <389316.patch.da526877b6fd@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev> <389316.patch.da526877b6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316#discussion_r1992267642
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dircolors-solarized/package.nix b/pkgs/by-name/di/dircolors-solarized/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    for f in dircolors.*; do
> +      install -Dm644 $f $out/''${f#dircolors.}
> +    done
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +  meta = {
> +    description = "Repository of themes for GNU ls (configured via GNU dircolors) that support Ethan Schoonover’s Solarized color scheme.";

```suggestion
    description = "Repository of themes for GNU ls (configured via GNU dircolors) that support Ethan Schoonover’s Solarized color scheme";
```
