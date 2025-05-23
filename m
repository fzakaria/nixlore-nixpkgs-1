From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 19:31:14 +0000
Message-ID: <408513.rc2105294484@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105109086@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105109086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105294484
X-GitHub-Login: pluiedev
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

Agreed. There are like 5 other apps within the `cosmic-utils` org that are packaged in Nixpkgs, which IMO is enough to warrant their separate team
