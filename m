From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:42:55 +0000
Message-ID: <376176.rc1995803927@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995803927
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,250 @@
> [...]
> +          six
> +          sortedcontainers
> +          stack-data
> +          typing-extensions
> +          unittest-xml-reporting
> +          wrapt
> +        ]);
> +      '';

Why do we need to expose this as a module option anyway, if it is made internal?
