From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-udev-rules: 1.0.0 -> 1.1.0
Date: Fri, 02 May 2025 11:24:25 +0000
Message-ID: <373884.rc2071474257@nixpkgs.nixlore.dev>
In-Reply-To: <373884.rc2051340629@nixpkgs.nixlore.dev>
References: <373884@nixpkgs.nixlore.dev> <373884.rc2051340629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373884#discussion_r2071474257
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
> @@ -6,15 +6,22 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-uq1+YQg+oe5UFphpy1AdxEYaPFyRle6ffYOPoU6Li28=";
> +    hash = "sha256-LKpd6O9suAc2+FFgpuyTClEgL/JiZiokH3DV8P3C7Aw=";
>    };
>  
> +  # The repository already contains the generated rules.  Building would only
> +  # re-generate them.
> +  dontBuild = true;

i did a regenerate with this overlay, feels free to copy it or take inspiration :)
https://github.com/a4blue/own-nix-os-config/blob/87f993831c3aee1aff0971d1b80d898f45821851/overlays/previous.nix
