From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Wed, 10 Apr 2024 01:47:12 +0000
Message-ID: <300794.rc1558669409@nixpkgs.nixlore.dev>
In-Reply-To: <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev> <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#discussion_r1558669409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  meta = {
> +    description = "Qt based cross-platform GUI proxy configuration manager";
> +    homepage = "https://github.com/MatsuriDayo/nekoray";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "nekoray";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.linux;
```

Builds fail on ofBorg, upstream also doesn't support Darwin very well
