From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: 2.13.0 -> 2.15.0
Date: Fri, 11 Apr 2025 01:29:33 +0000
Message-ID: <395614.rc2038662674@nixpkgs.nixlore.dev>
In-Reply-To: <395614.rc2030124709@nixpkgs.nixlore.dev>
References: <395614@nixpkgs.nixlore.dev> <395614.rc2030124709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395614#discussion_r2038662674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint/package.nix b/pkgs/by-name/zi/zint/package.nix
> @@ -2,56 +2,45 @@
> [...]
> +    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
>    };
>  
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> -

fixed in https://github.com/zint/zint/pull/8

Going to force push this onto this PR.
