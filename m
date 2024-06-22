From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-menu: init at 0-unstable-2024-06-18
Date: Sat, 22 Jun 2024 06:32:27 +0000
Message-ID: <320916.rc1649580139@nixpkgs.nixlore.dev>
In-Reply-To: <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev> <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916#discussion_r1649580139
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "prefix="
> +  ];
> +
> +  meta = with lib; {
> +    description = "A C implementation of Emacs Hydra to be used in the terminal.";

```suggestion
    description = "C implementation of Emacs Hydra to be used in the terminal";
```
