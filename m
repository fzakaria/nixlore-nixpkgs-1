From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanagawa-gtk-theme: init at 0-unstable-2023-07-03, kanagawa-icon-theme: init at 0-unstable-2023-07-03
Date: Thu, 07 Mar 2024 19:55:06 +0000
Message-ID: <277073.rc1516744883@nixpkgs.nixlore.dev>
In-Reply-To: <277073.patch.e1cd8953ba16@nixpkgs.nixlore.dev>
References: <277073@nixpkgs.nixlore.dev> <277073.patch.e1cd8953ba16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277073#discussion_r1516744883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanagawa-icon-theme/package.nix b/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An icon theme for the Kanagawa colour palette";
> +    homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ iynaix ];
> +    platforms = platforms.all;

```suggestion
    platforms = gtk3.meta.platforms;
```
