From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Sat, 24 Aug 2024 00:05:17 +0000
Message-ID: <336816.rc1729620198@nixpkgs.nixlore.dev>
In-Reply-To: <336816.rc1729496485@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev> <336816.rc1729496485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816#discussion_r1729620198
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix b/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dependencies = [ ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/nikshriv/cync_lights/commits/main/";
> +    description = "Home Assistant Integration for controlling Cync switches, plugs, and bulbs";
> +    homepage = "https://github.com/nikshriv/cync_lights";
> +    maintainers = with maintainers; [ ndarwincorn ];
> +    license = licenses.unlicensed;

https://github.com/nikshriv/cync_lights/issues/106

Will update once the repo is licensed.
