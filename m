From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Thu, 11 Apr 2024 17:29:01 +0000
Message-ID: <295711.rc1561368175@nixpkgs.nixlore.dev>
In-Reply-To: <295711.patch.10062752e1d5@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev> <295711.patch.10062752e1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#discussion_r1561368175
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libadwaita
> +    desktop-file-utils
> +    libGL
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.gnome.org/guidog/livi";
> +    description = "μPlayer A small video player targeting mobile devices";

```suggestion
    description = "A small video player targeting mobile devices (also named μPlayer)";
```
