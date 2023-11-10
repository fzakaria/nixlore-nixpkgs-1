From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dazl: init at 7.11.0
Date: Fri, 10 Nov 2023 20:07:36 +0000
Message-ID: <263614.rc1389865353@nixpkgs.nixlore.dev>
In-Reply-To: <263614.patch.ef8a8c13560c@nixpkgs.nixlore.dev>
References: <263614@nixpkgs.nixlore.dev> <263614.patch.ef8a8c13560c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263614#discussion_r1389865353
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    # optional
> +
> +    #async-exit-stack
> +    #dataclasses
> +    google-auth
> +    oauthlib
> +    prometheus_client

```suggestion
    prometheus-client
```
