From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sat, 08 Feb 2025 13:11:41 +0000
Message-ID: <380312.rc1947788097@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1947788097
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3899,6 +3899,8 @@ with pkgs;
>      autoconf = buildPackages.autoconf269;
>    };
>  
> +  libcosmicAppHook = callPackage ../build-support/setup-hooks/libcosmicAppHook {};
> +

This is currently causing eval to fail since it was moved to by-name
