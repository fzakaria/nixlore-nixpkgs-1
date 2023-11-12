From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix screen sharing on wayland
Date: Sun, 12 Nov 2023 15:01:58 +0000
Message-ID: <267050.r1726276174@nixpkgs.nixlore.dev>
In-Reply-To: <267050@nixpkgs.nixlore.dev>
References: <267050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267050#pullrequestreview-1726276174
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have tested this on Hyprland and can confirm this works.

However, this is the result of nixpkgs-review:
```
2 packages built:
signal-desktop signal-desktop-beta

error: build log of '/nix/store/iw1fsg63ah2m10rmj89gqxnp7575fc93-signal-desktop-6.37.0.drv^*' is not available
```

Reviewed-by: MikaelFangel <MikaelFangel@users.noreply.github.com>
