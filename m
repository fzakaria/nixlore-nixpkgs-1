From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 16:46:17 +0000
Message-ID: <419015.rc2270542782@nixpkgs.nixlore.dev>
In-Reply-To: <419015@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#discussion_r2270542782
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -367,6 +367,16 @@ in
> [...]
> +      type = types.nullOr types.str;
> +      example = "rescue.target";
> +      description = ''
> +        Target that should be started when Alt+ArrowUp is pressed on the console;
> +        see {manpage}`systemd.special(7)`.
> +      '';
> +    };
> +

possibly remove kbrequest.target in its entirety? see https://github.com/NixOS/nixpkgs/pull/419015#pullrequestreview-3111792107

```suggestion
```
