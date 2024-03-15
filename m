From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 15 Mar 2024 07:14:00 +0000
Message-ID: <287236.rc1525843477@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1525032650@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1525032650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1525843477
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,78 @@
> [...]
> +  hardened = false;
> +};
>  ```
>  
> -The `enable` option is mainly kept for backward compatibility, as defining netbird
> -tunnels through the `tunnels` option is more expressive.
> +This will set up a `netbird.service` listening on the port `51820` associated to the
> +`wt0` interface. There will also be `netbird-wt0` binary installed in addition to `netbird`.

created an alias for `netbird` and `netbird-ui` command
