From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:22:37 +0000
Message-ID: <338177.rc1771043370@nixpkgs.nixlore.dev>
In-Reply-To: <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771043370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/quakejs.nix b/nixos/modules/services/web-servers/quakejs.nix
> @@ -0,0 +1,207 @@
> [...]
> +          Port for the server to listen on.
> +        '';
> +      };
> +
> +      extraConfig = mkOption {
> +        type = lines;
> +        description = ''
> +          Extra configuration options. Note that options changed via RCON will not be persisted. To list all possible options, use “cvarlist 1” via RCON.

```suggestion
          Extra configuration options. Note that options changed via RCON will not be persisted. To list all possible options, use ``cvarlist 1`` via RCON.
```
