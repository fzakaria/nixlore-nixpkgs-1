From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Sat, 12 Oct 2024 03:02:56 +0000
Message-ID: <334482.rc1797537493@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795814860@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795814860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1797537493
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.str;
> +      example = "https://github.com/me/my-pr-tracker-fork";
> +
> +      default = "https://git.qyliss.net/pr-tracker";
> +      description = ''
> +        The URL where users can download the program's source code.
> +      '';
> +    };

I like the idea of using `cfg.package.meta.homepage`

What do you think @alyssais ?
