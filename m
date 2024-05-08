From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac123: 0.0.12 -> 2.1.1, reformat, move to pkgs/by-name
Date: Wed, 08 May 2024 20:05:44 +0000
Message-ID: <310150.rc1594566112@nixpkgs.nixlore.dev>
In-Reply-To: <310150.patch.040441451b6d@nixpkgs.nixlore.dev>
References: <310150@nixpkgs.nixlore.dev> <310150.patch.040441451b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310150#discussion_r1594566112
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac123/package.nix b/pkgs/by-name/fl/flac123/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/flac123/flac123";
> +    description = "A command-line program for playing FLAC audio files";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ kiike ];

```suggestion
    maintainers = with lib.maintainers; [ kiike ];
```
