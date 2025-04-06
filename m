From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Sun, 06 Apr 2025 20:06:52 +0000
Message-ID: <389967.c2781626745@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2781626745
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it under `packages` in home-manager. I'm on NixOS, Gnome 47, Wayland.

I don't know if this could possibly have an effect:

```nix
targets.genericLinux.enable = true;
xdg.mime.enable = true;
xdg.systemDirs.data =
    [ "${config.home.homeDirectory}/.nix-profile/share/applications" ];
```

I should also mention that I tried comparing with beeper 3.110.1 and I didn't notice a difference in the placement of the icons dir other than different resolutions.
