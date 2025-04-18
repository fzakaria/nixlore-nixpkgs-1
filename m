From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: 2.0.2 -> 2.0.2-unstable-2024-12-26
Date: Fri, 18 Apr 2025 15:24:02 +0000
Message-ID: <399582.rc2050768569@nixpkgs.nixlore.dev>
In-Reply-To: <399582.rc2050640092@nixpkgs.nixlore.dev>
References: <399582@nixpkgs.nixlore.dev> <399582.rc2050640092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399582#discussion_r2050768569
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taxi/package.nix b/pkgs/by-name/ta/taxi/package.nix
> @@ -1,58 +1,56 @@
> [...]
>    ];
>  
>    buildInputs = [
> -    gtk3
> +    gtk4
> +    libadwaita
>      libgee
>      libhandy

Seems `libgee` isn't needed either, so can just remove all of that stuff. I put gtk4 back.
