From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Fri, 22 Nov 2024 10:04:29 +0000
Message-ID: <341239.rc1853663799@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.992670d21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1853663799
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = {
> +    description = "Image and texture viewer";
> +    homepage = "https://github.com/bluescan/tacentview";
> +    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${version}";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ PopeRigby ];
> +    mainProgram = "tacentview";
> +    platforms = lib.platforms.all;

Are you sure? Upstream's description reads like it only supports linux and windows
```suggestion
    platforms = with lib.platforms; linux ++ windows;
```
