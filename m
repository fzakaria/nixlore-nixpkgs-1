From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.steam.extraCompatPackages not propagating STEAM_EXTRA_COMPAT_TOOLS_PATHS
Date: Mon, 25 Mar 2024 20:18:52 +0000
Message-ID: <298919.c2018839468@nixpkgs.nixlore.dev>
In-Reply-To: <298919@nixpkgs.nixlore.dev>
References: <298919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298919#issuecomment-2018839468
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously I just tried to set 

```
      extraEnv = {
        STEAM_FORCE_DESKTOPUI_SCALING = "1.5";
      };
```

and that environment variable is missing from steam as well
