From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gif_load: init at unstable-2019-01-06
Date: Thu, 24 Oct 2024 07:21:28 +0000
Message-ID: <270673.rc1814410201@nixpkgs.nixlore.dev>
In-Reply-To: <270673.patch.c386912d00ce@nixpkgs.nixlore.dev>
References: <270673@nixpkgs.nixlore.dev> <270673.patch.c386912d00ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270673#discussion_r1814410201
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gif_load/package.nix b/pkgs/by-name/gi/gif_load/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    cp gif_load.h $out/include/${finalAttrs.pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A slim, fast and header-only GIF loader written in C";
> +    homepage = "https://github.com/hidefromkgb/gif_load.git";
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.all;
    license = licenses.publicDomain;
```
