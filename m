From: "TheK0tYaRa" <TheK0tYaRa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to display and/or start on unstable.hyprland or possibly through xwayland specifically
Date: Fri, 23 Feb 2024 04:39:33 +0000
Message-ID: <290752.c1960723234@nixpkgs.nixlore.dev>
In-Reply-To: <290752@nixpkgs.nixlore.dev>
References: <290752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290752#issuecomment-1960723234
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of past knowledge. vkcube doesn't start up in hyprland but does in xfce. Need i post the output here or is it worth a separate issue? vkcube-wayland runs fine however.

Oh nevermind i've noticed the llvmpipe part. `glxgears` also runs via it. Here is the hardware part of nix config:
```
hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };
```
