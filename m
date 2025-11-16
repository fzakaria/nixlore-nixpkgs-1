From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 16 Nov 2025 19:23:35 +0000
Message-ID: <423867.rc2532176181@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2532176181
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    };
> +    # run with: nix-shell ./maintainers/scripts/update.nix --argstr package dawarich
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/Freika/dawarich/blob/${finalAttrs.version}/CHANGELOG.md";
> +    description = "Self-hostable alternative to Google Location History (Google Maps Timeline) ";

```suggestion
    description = "Self-hostable alternative to Google Location History (Google Maps Timeline)";
```
