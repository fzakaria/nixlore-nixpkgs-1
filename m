From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Mon, 23 Dec 2024 15:18:52 +0000
Message-ID: <367381.rc1895861090@nixpkgs.nixlore.dev>
In-Reply-To: <367381.rc1895068146@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.rc1895068146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1895861090
X-GitHub-Login: D4ndellion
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

Done in https://github.com/nordicopen/easee_hass/issues/543 and they were quick to follow up with https://github.com/nordicopen/easee_hass/commit/2136ad8ec73a9cf87953b39470a6609f79ff770c

Of course the release packaged here hasn't been released under MIT yet, and the addition of the license was done without any public display of consent from the other authors, but that's pretty par for the course with these projects I guess.

Should I just mark it as MIT regardless?
