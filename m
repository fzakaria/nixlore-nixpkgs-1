From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wljoywake: init at 0.3
Date: Wed, 17 Apr 2024 17:09:20 +0000
Message-ID: <281746.rc1569183221@nixpkgs.nixlore.dev>
In-Reply-To: <281746.r2006658027@nixpkgs.nixlore.dev>
References: <281746@nixpkgs.nixlore.dev> <281746.r2006658027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281746#discussion_r1569183221
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/wljoywake/default.nix b/pkgs/tools/games/wljoywake/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Wayland tool for idle inhibit when using joysticks";
> +    homepage = "https://github.com/nowrep/wljoywake";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.jtrees ];

```suggestion
    maintainers = [ maintainers.jtrees ];
    mainProgram = "wljoywake";
```
