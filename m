From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Sun, 11 Aug 2024 16:41:28 +0000
Message-ID: <330914.rc1713021074@nixpkgs.nixlore.dev>
In-Reply-To: <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev> <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#discussion_r1713021074
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
> @@ -1,64 +1,73 @@
> [...]
>      autoPatchelfHook
> -    godot3-headless
> +    godot_4
>    ];
>  
> -  buildInputs = [
> -    libGLU
> +  runtimeDependencies = map lib.getLib [

Whenever possible, order by alphabetical order.
