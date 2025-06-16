From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcon-cli: init at 1.7.0
Date: Mon, 16 Jun 2025 05:34:42 +0000
Message-ID: <417108.rc2149078393@nixpkgs.nixlore.dev>
In-Reply-To: <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
References: <417108@nixpkgs.nixlore.dev> <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417108#discussion_r2149078393
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcon-cli/package.nix b/pkgs/by-name/rc/rcon-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      "^([0-9.]+)$"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "A little RCON cli based on james4k's RCON library for golang";
> +    homepage = "https://github.com/itzg/rcon-cli";
> +    changelog = "https://github.com/itzg/rcon-cli/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/itzg/rcon-cli/releases/tag/${finalAttrs.version}";
```
