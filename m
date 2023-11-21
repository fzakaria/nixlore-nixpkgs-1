From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Tue, 21 Nov 2023 17:48:24 +0000
Message-ID: <269005.rc1400957651@nixpkgs.nixlore.dev>
In-Reply-To: <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1400957651
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/bin
> +    cp cp-p mv-p $out/bin/
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Naheel-Azawy/cp-p";
> +    description = "cp (and mv), with progress";
> +    license = with lib.licenses; [ gpl3Only ];

```suggestion
    license = with lib.licenses; [ gpl3Plus ];
```

> If the Program does not specify a version number of the GNU General Public License, you may choose any version ever published by the Free Software Foundation.
