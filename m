From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeplane: 1.9.14 -> 1.11.8
Date: Wed, 03 Jan 2024 14:37:41 +0000
Message-ID: <275479.rc1440526679@nixpkgs.nixlore.dev>
In-Reply-To: <275479.patch.ba7a904f9f28@nixpkgs.nixlore.dev>
References: <275479@nixpkgs.nixlore.dev> <275479.patch.ba7a904f9f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275479#discussion_r1440526679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -43,80 +66,88 @@ let
> [...]
>  
>    meta = with lib; {
>      description = "Mind-mapping software";
>      homepage = "https://freeplane.org/";
>      license = licenses.gpl2Plus;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ chaduffy ];
> +    # platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
```
we should probably keep this
