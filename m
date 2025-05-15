From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Thu, 15 May 2025 19:29:24 +0000
Message-ID: <398141.rc2091836516@nixpkgs.nixlore.dev>
In-Reply-To: <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.patch.39529f928b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2091836516
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -188,7 +202,51 @@ lib.makeExtensible (self: {
> [...]
> +        name = "lix-${version}";
> +        inherit src;
> +        hash = "sha256-YMyNOXdlx0I30SkcmdW/6DU0BYc3ZOa2FMJSKMkr7I8=";
> +      };
> +    };
> +  };
> +
> +  latest = self.lix_2_93;

Should we set this as stable too? AFAIK there are no upstream or third party blockers like 2.92, and @RaitoBezarius signaled towards skipping over that release anyways [here](https://github.com/NixOS/nixpkgs/pull/405718#issuecomment-2869961790)
