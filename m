From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: init at 0.7.5
Date: Wed, 27 Nov 2024 22:07:51 +0000
Message-ID: <354961.rc1861291000@nixpkgs.nixlore.dev>
In-Reply-To: <354961.patch.693d698b1f91@nixpkgs.nixlore.dev>
References: <354961@nixpkgs.nixlore.dev> <354961.patch.693d698b1f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354961#discussion_r1861291000
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    description = "Intuitive screenwriting app that streamlines the writing process";
> +    homepage = "https://starc.app/";
> +    mainProgram = "starc";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ pancaek ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = [ "x86_64-linux" ];
```
Fairly sure the AppImage is limited to one platform.
