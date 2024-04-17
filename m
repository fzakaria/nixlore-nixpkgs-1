From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Wed, 17 Apr 2024 23:02:39 +0000
Message-ID: <277549.c2062622574@nixpkgs.nixlore.dev>
In-Reply-To: <277549@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#issuecomment-2062622574
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Ok, thanks. I'm on plasma (wayland). I've been trying to get Hyprland to work but have been unable ([tpwrules/nixos-apple-silicon#159](https://github.com/tpwrules/nixos-apple-silicon/issues/159) [tpwrules/nixos-apple-silicon#136](https://github.com/tpwrules/nixos-apple-silicon/issues/136))

@n8henrie a workaround was recently discovered.  You should be able to get it working by adding the following to your nix config.

```nix
  environment.variables = {
    WLR_DRM_DEVICES = "/dev/dri/card0";
  };
```
