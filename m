From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: ZapZap 6.0.1.8 still crashes on start
Date: Wed, 09 Jul 2025 21:50:44 +0000
Message-ID: <423107.c3054188394@nixpkgs.nixlore.dev>
In-Reply-To: <423107@nixpkgs.nixlore.dev>
References: <423107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423107#issuecomment-3054188394
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`QT_QPA_PLATFORM=xcb zapzap` changes nothing. `pgrep xwayland` does not show anything.

I do have this in my config, but there is no xwayland in my path either.
```
programs = {
    hyprland = {
      enable = true;
      xwayland.enable = true;
    };
};
```

Is there something else I need to do to get xwayland? @hatch01
