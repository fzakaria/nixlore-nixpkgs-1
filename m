From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Fri, 16 May 2025 09:26:00 +0000
Message-ID: <398141.rc2092692036@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2091836516@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2091836516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2092692036
X-GitHub-Login: RaitoBezarius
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

I do think we have one major regression, which is the SSH wrapper stuff, atm, that I will be trying to fix in https://gerrit.lix.systems/c/lix/+/3159 and backport it. cc @lf-
