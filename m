From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 19:29:00 +0000
Message-ID: <408513.rc2105292168@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105109086@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105109086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105292168
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Web applications at your fingertips";
> +    homepage = "https://github.com/cosmic-utils/web-apps";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ pluiedev ];

I think another team needs to be made for the third-party COSMIC applications, just like there is one for GNOME Circles
