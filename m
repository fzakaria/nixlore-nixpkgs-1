From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: init at 20250223
Date: Sat, 29 Mar 2025 03:45:29 +0000
Message-ID: <341767.rc2019691368@nixpkgs.nixlore.dev>
In-Reply-To: <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
References: <341767@nixpkgs.nixlore.dev> <341767.patch.2484da95b615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341767#discussion_r2019691368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://github.com/pixop/video-compare";
> +    description = "Split screen video comparison tool";
> +    maintainers = with lib.maintainers; [ orivej ];
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.unix;

```suggestion
    mainProgram = "video-compare";
    platforms = lib.platforms.unix;
```
