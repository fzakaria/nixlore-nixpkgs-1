From: "tftio" <tftio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Wed, 19 Mar 2025 14:45:37 +0000
Message-ID: <389617.c2736912127@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2736912127
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
services.netatalk = {
    enable = true;
    settings = {
      Global = {
        "mimic model" = "TimeCapsule6,106";
        "vol db path" = "/etc/netatalk/afp_voluuid.conf";
        "signature" = "9531702322137189";
        "server name" = "Hemulen";
      };
      Homes = {
        "basedir regex" = "/home";
        path = "netatalk";
      };
    };
  };
```
