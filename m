From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 21:47:12 +0000
Message-ID: <367381.rc1895068146@nixpkgs.nixlore.dev>
In-Reply-To: <367381.patch.6ce4aaa6e831@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.patch.6ce4aaa6e831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1895068146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/easee/package.nix b/pkgs/servers/home-assistant/custom-components/easee/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pyeasee
> +  ];
> +
> +  meta = {
> +    description = "Custom component for Easee EV charger integration with Home Assistant";
> +    homepage = "https://github.com/nordicopen/easee_hass";
> +    changelog = "https://github.com/nordicopen/easee_hass/releases/tag/v${version}";
> +    license = lib.licenses.unfree;

Can you file an issue? Most often this is just an oversight in the home-assistant ecosystem. Because how can HACS distribute them otherwise?
