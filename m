From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] SDL: adoptions and refactors
Date: Wed, 08 May 2024 21:06:13 +0000
Message-ID: <308379.rc1594680245@nixpkgs.nixlore.dev>
In-Reply-To: <308379.rc1594678336@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev> <308379.rc1594678336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379#discussion_r1594680245
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vp/package.nix b/pkgs/by-name/vp/vp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/erikg/vp";
> +    description = "SDL based picture viewer/slideshow";
> +    license  = lib.licenses.gpl3Plus;
> +    mainProgram = "vp";
> +    maintainers = with lib.maintainers; [ AndersonTores ];

I think it's better to use the `a -> b` commit message schema for onscripter-en, even if it is a downgrade
