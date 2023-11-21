From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Tue, 21 Nov 2023 17:51:35 +0000
Message-ID: <269005.rc1400960916@nixpkgs.nixlore.dev>
In-Reply-To: <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1400960916
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Naheel-Azawy/cp-p";
> +    description = "cp (and mv), with progress";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
```
Isn't this the default?
