From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sat, 08 Feb 2025 13:25:43 +0000
Message-ID: <380312.rc1947808736@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1947808736
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3899,6 +3899,8 @@ with pkgs;
>      autoconf = buildPackages.autoconf269;
>    };
>  
> +  libcosmicAppHook = callPackage ../by-name/li/libcosmicAppHook {};
> +

By-name packages don't need to be in `all-packages.nix` 😅

```suggestion
```
