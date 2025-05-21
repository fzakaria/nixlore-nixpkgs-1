From: "TheTaoOfSu" <TheTaoOfSu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deutex: init at 5.2.3
Date: Wed, 21 May 2025 20:18:12 +0000
Message-ID: <409483.rc2101090458@nixpkgs.nixlore.dev>
In-Reply-To: <409483.rc2100875219@nixpkgs.nixlore.dev>
References: <409483@nixpkgs.nixlore.dev> <409483.rc2100875219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409483#discussion_r2101090458
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "Command-line tool to reate and modify WAD files for games built on the original Doom engine";
> +    homepage = "https://github.com/Doom-Utils/deutex";
> +    #license = lib.licenses;

You're 100% right, I got this mixed up with another app I was considering packaging. I'll sort it as soon as I can tomorrow.
