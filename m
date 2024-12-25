From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Wed, 25 Dec 2024 04:06:02 +0000
Message-ID: <367042.rc1897086498@nixpkgs.nixlore.dev>
In-Reply-To: <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1897086498
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-bws4LwpJGfq0hCA2Fq51uCMvr0arbayppq1jvDrILZI=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  meta = {
> +    description = "A TUI and CLI to manage your Servarrs";

Avoid leading articles (see pkgs/README.md)
```suggestion
    description = "TUI and CLI to manage your Servarrs";
```
