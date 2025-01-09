From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixi: 0.38.0 -> 0.39.5
Date: Thu, 09 Jan 2025 16:39:16 +0000
Message-ID: <372173.rc1909138989@nixpkgs.nixlore.dev>
In-Reply-To: <372173.rc1909095209@nixpkgs.nixlore.dev>
References: <372173@nixpkgs.nixlore.dev> <372173.rc1909095209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372173#discussion_r1909138989
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -3,40 +3,37 @@
> [...]
> -      "async_zip-0.0.17" = "sha256-3k9rc4yHWhqsCUJ17K55F8aQoCKdVamrWAn6IDWo3Ss=";
> -      "pubgrub-0.2.1" = "sha256-8TrOQ6fYJrYgFNuqiqnGztnHOqFIEDi2MFZEBA+oks4=";
> -      "reqwest-middleware-0.3.3" = "sha256-KjyXB65a7SAfwmxokH2PQFFcJc6io0xuIBQ/yZELJzM=";
> -      "tl-0.7.8" = "sha256-F06zVeSZA4adT6AzLzz1i9uxpI1b8P1h+05fFfjm3GQ=";
> -      "uv-auth-0.0.1" = "sha256-xy/fgy3+YvSdfq5ngPVbAmRpYyJH27Cft5QxBwFQumU=";
> -    };
> -  };
> +  # TODO: IMPORTANT! Remove this patch when the next version is released.

I removed `IMPORTANT!` and keep the `TODO:` prefix. Because the `TODO:` prefix can be high light by vscode extension [TODO tree](https://marketplace.visualstudio.com/items?itemName=Gruntfuggly.todo-tree)
