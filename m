From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waywall: init at 0-unstable-2025-02-07
Date: Sat, 08 Feb 2025 12:05:07 +0000
Message-ID: <380318.rc1947697675@nixpkgs.nixlore.dev>
In-Reply-To: <380318.r2603605510@nixpkgs.nixlore.dev>
References: <380318@nixpkgs.nixlore.dev> <380318.r2603605510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380318#discussion_r1947697675
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15639,6 +15639,8 @@ with pkgs;
>      plugins = with wayfirePlugins; [ wcm wf-shell ];
>    };
>  
> +  waywall = callPackage ../by-name/wa/waywall/package.nix { };
> +

```suggestion
```
Not needed for new packages
