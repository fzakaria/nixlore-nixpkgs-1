From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Wed, 19 Jun 2024 14:47:34 +0000
Message-ID: <317781.rc1646336443@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1644743664@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1644743664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1646336443
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      mit0
> +    ];
> +    maintainers = with lib.maintainers; [
> +      kiike
> +      imadnyc
> +      jleightcap
> +    ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

yeah, you're right: we found a relevant build configuration (in another project, but with shared lineage with this library): updated here https://github.com/NixOS/nixpkgs/blob/a39f5aaa5d28cc8638f72e8787e0bca9d81f1cee/pkgs/by-name/li/librandombytes/package.nix#L62-L77
