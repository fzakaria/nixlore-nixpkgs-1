From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finalcut: init at 0.9.1
Date: Mon, 13 Jan 2025 14:00:24 +0000
Message-ID: <371143.rc1913237306@nixpkgs.nixlore.dev>
In-Reply-To: <371143.patch.072cf6784aef@nixpkgs.nixlore.dev>
References: <371143@nixpkgs.nixlore.dev> <371143.patch.072cf6784aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371143#discussion_r1913237306
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalcut/package.nix b/pkgs/by-name/fi/finalcut/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = {
> +    description = "A text-based widget toolkit";
> +    homepage = "https://github.com/gansm/finalcut";

```suggestion
    homepage = "https://github.com/gansm/finalcut";
    changelog = "https://github.com/gansm/finalcut/releases/tag/${finalAttrs.version}";
```
