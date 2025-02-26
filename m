From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Wed, 26 Feb 2025 06:35:00 +0000
Message-ID: <383276.c2684038765@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2684038765
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@luochen1990](https://github.com/luochen1990) Which other components are you using?

@dotlambda 

```nix
    services.home-assistant.extraComponents = [
      "ffmpeg"
      "homekit"
    ];

    services.home-assistant.customComponents = [
      pkgs.home-assistant-custom-components.xiaomi_miot
      packages.ha-xiaomi-home
    ];
```
