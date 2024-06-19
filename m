From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific: remove licenses.gpl2
Date: Wed, 19 Jun 2024 15:09:10 +0000
Message-ID: <314833.rc1646367395@nixpkgs.nixlore.dev>
In-Reply-To: <314833.patch.95cc312a6806@nixpkgs.nixlore.dev>
References: <314833@nixpkgs.nixlore.dev> <314833.patch.95cc312a6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314833#discussion_r1646367395
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = with lib; {
>      description = "Linux kernel driver for Xbox One and Xbox Series X|S accessories";
>      homepage = "https://github.com/medusalix/xone";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

```suggestion
    license = licenses.gpl2Plus;
```

https://github.com/medusalix/xone/blob/29ec3577e52a50f876440c81267f609575c5161e/bus/bus.c#L1
