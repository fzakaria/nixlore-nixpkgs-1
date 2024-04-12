From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Fri, 12 Apr 2024 19:19:48 +0000
Message-ID: <301039.rc1563072963@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1551052994@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1551052994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1563072963
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -160,6 +160,10 @@ merging is handled.
>      may result in [precision loss](https://github.com/NixOS/nix/issues/5733).
>      :::
>  
> +`types.hex`
> +
> +:   A hexadecimal number.

Added more info, let me know what you think :D
