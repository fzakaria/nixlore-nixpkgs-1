From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:21:32 +0000
Message-ID: <305132.rc1573921494@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.16e903fdd886@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.16e903fdd886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573921494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/simplesamlphp.nix b/nixos/modules/services/web-apps/simplesamlphp.nix
> @@ -0,0 +1,140 @@
> [...]
> +          type = types.str;
> +          readOnly = true;
> +          description = ''
> +            Path to the SimpleSAMLphp config directory.
> +
> +            ::: {.note}
> +            This option is read-only and managed by NixOS.
> +            :::

```suggestion
```
that is already indicated by readOnly
