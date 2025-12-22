From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Mon, 22 Dec 2025 09:33:57 +0000
Message-ID: <350065.rc2639256724@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2639256724
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +        ExecStart = getExe cfg.package;
> +        Restart = "on-failure";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ diniamo nanoyaki ];

```suggestion
  meta.maintainers = with lib.maintainers; [
    diniamo
    nanoyaki
  ];
```
