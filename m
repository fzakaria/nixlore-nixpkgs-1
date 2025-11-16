From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 16 Nov 2025 21:28:58 +0000
Message-ID: <423867.rc2532253840@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2532253840
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  nodejs,
> +  npmHooks,
> +  ruby_3_4,
> +  stdenv,
> +  tailwindcss_3,
> +
> +  sources ? ./. + "/sources.json",
> +  gemset ? import (./. + "/gemset.nix"),

```suggestion
  sources ? ./sources.json,
  gemset ? import ./gemset.nix,
```

Remove the extra line and no need for the string manipulation.
