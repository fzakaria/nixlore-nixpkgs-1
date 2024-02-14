From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwsteamgtk: init at 0.6.9
Date: Wed, 14 Feb 2024 02:17:26 +0000
Message-ID: <280103.rc1488807663@nixpkgs.nixlore.dev>
In-Reply-To: <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
References: <280103@nixpkgs.nixlore.dev> <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280103#discussion_r1488807663
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    blueprint-compiler
> +    desktop-file-utils
> +    meson
> +    ninja
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook4
```
