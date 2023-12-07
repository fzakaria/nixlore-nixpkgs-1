From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: init at unstable-2023-12-06
Date: Thu, 07 Dec 2023 04:07:08 +0000
Message-ID: <272596.rc1418302960@nixpkgs.nixlore.dev>
In-Reply-To: <272596.patch.5474e93437e9@nixpkgs.nixlore.dev>
References: <272596@nixpkgs.nixlore.dev> <272596.patch.5474e93437e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272596#discussion_r1418302960
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
> @@ -7,4 +7,6 @@
>    mini-graph-card = callPackage ./mini-graph-card {};
>  
>    mini-media-player = callPackage ./mini-media-player {};
> +
> +  zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmapmini-media-player {};

```suggestion
  zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmap {};
```
