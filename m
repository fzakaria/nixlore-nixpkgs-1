From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 06:07:25 +0000
Message-ID: <357229.rc1864102195@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864102195
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/kanboard.nix b/nixos/tests/web-apps/kanboard.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  {
> +    name = "kanboard";
> +    meta.maintainers = with pkgs.lib.maintainers; [ yzx9 ];
> +
> +    nodes = {
> +      machine =
> +        { ... }:

```suggestion
```

You should be able to omit this
