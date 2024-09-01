From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 01 Sep 2024 10:08:18 +0000
Message-ID: <310474.c2323268079@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2323268079
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador I have no idea about that. Anyway, it should be reported to developer. However, I test it on gnome before and no similar problem appears. This app only supports X11 now. Prevent running on Xwayland.

I only use:
```nix
services.xserver = {
  enable = true;
};
services.xserver.displayManager.gdm.enable = true;
services.xserver.desktopManager.gnome.enable = true;
```

in my VM config on this pr branch. 

Please confirm that the issue does not appear for you and post your minimal config here. 

I also agree that this cannot be fixed by us.
