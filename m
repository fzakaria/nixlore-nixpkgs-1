From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Mon, 23 Dec 2024 15:25:49 +0000
Message-ID: <367381.rc1895867154@nixpkgs.nixlore.dev>
In-Reply-To: <367381.rc1895068146@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.rc1895068146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1895867154
X-GitHub-Login: lucasew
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

I'd suggest to wait for the first version that has the license to be released then bump this PR to package that.
