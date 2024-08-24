From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 14:06:50 +0000
Message-ID: <336887.rc1729997465@nixpkgs.nixlore.dev>
In-Reply-To: <336887.rc1729995841@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev> <336887.rc1729995841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#discussion_r1729997465
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
> @@ -1,35 +1,45 @@
> [...]
> +      "hyper-rustls-0.24.1" = "sha256-dYN42bnbY+4+etmimrnoyzmrKvCZ05fYr1qLQFvzRTk=";
> +      "rheaper-0.2.0" = "sha256-u5z6J1nmUbIQjDDqqdkT0axNBOvwbFBYghYW/r1rDHc=";
> +      "s3s-0.10.1-dev" = "sha256-y4DZnRsQzRNsCIp6vrppZkfXSP50LCHWYrKRoIHYPik=";
>      };
>    };
>  
>    nativeBuildInputs = [
> +    cmake

It's the only way I could get it to build. I'm probably out of my depth here then.
