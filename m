From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 07:55:34 +0000
Message-ID: <300630.rc1546067960@nixpkgs.nixlore.dev>
In-Reply-To: <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev> <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#discussion_r1546067960
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -4,35 +4,34 @@
> [...]
> -    rev = "v0.6";
> -    hash = "sha256-ZD19Q2MxMQd3yEKbY90GFCrerie5/jzgO8do4JQDoKM=";
> +    rev = "v1.0.2";
> +    hash = "sha256-wvFdjsDtKH7CpbEpQjzWtLC4RVOU9+D2rSK0Xo1cJqo=";
>    };
>  
> -  # https://github.com/draios/sysdig/blob/0.35.1/cmake/modules/driver.cmake
> +  # https://github.com/draios/sysdig/blob/0.36.0/cmake/modules/driver.cmake

I don't understand why this comment changed, but the block of code it's commenting did not.
