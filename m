From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] SDL: adoptions and refactors
Date: Wed, 08 May 2024 21:05:45 +0000
Message-ID: <308379.rc1594678336@nixpkgs.nixlore.dev>
In-Reply-To: <308379.patch.c8a167926583@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev> <308379.patch.c8a167926583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379#discussion_r1594678336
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

```
       error: undefined variable 'AndersonTores'

       at /home/pederbs/.cache/nixpkgs-review/pr-308379-7/nixpkgs/pkgs/by-name/vp/vp/package.nix:45:43:

           44|     mainProgram = "vp";
           45|     maintainers = with lib.maintainers; [ AndersonTores ];
             |                                           ^
           46|     inherit (SDL.meta) platforms;
```
