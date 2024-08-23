From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Fri, 23 Aug 2024 20:43:27 +0000
Message-ID: <336816.rc1729496485@nixpkgs.nixlore.dev>
In-Reply-To: <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev> <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816#discussion_r1729496485
X-GitHub-Login: mweinelt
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

That is not a valid license, and upstream has no license, so copyright likely applies. Please clarify the situation with upstream.
