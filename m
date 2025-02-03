From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 03 Feb 2025 22:09:50 +0000
Message-ID: <372170.rc1940133909@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1940130287@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1940130287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1940133909
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> [...]
> +    imports = [ nixpkgs.modules.services.foo ];
> +    foo.settings = {
> +      # ...
> +    };
> +  };
> +}
> +```
> +

Tell me if this should be a PR-towards-PR-branch instead, it felt short enough to discuss as a suggestion.
