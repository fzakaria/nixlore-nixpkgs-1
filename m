From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 14:43:53 +0000
Message-ID: <367381.rc1894956095@nixpkgs.nixlore.dev>
In-Reply-To: <367381.patch.6ce4aaa6e831@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.patch.6ce4aaa6e831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1894956095
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/easee/package.nix b/pkgs/servers/home-assistant/custom-components/easee/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dontBuild = true;
> +
> +  meta = {
> +    description = "Custom component for Easee EV charger integration with Home Assistant";
> +    homepage = "https://github.com/nordicopen/easee_hass";
> +    changelog = "https://github.com/nordicopen/easee_hass/releases/tag/v${version}";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ dandellion ];

Define this without `with` please.
