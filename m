From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: make hypridle start with graphical-session.target
Date: Thu, 10 Oct 2024 05:07:27 +0000
Message-ID: <347662.c2404035021@nixpkgs.nixlore.dev>
In-Reply-To: <347662@nixpkgs.nixlore.dev>
References: <347662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347662#issuecomment-2404035021
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with my configuration.

```
❯  systemctl --user status hypridle.service
● hypridle.service - Hyprland's idle daemon
     Loaded: loaded (/etc/systemd/user/hypridle.service; enabled; preset: ignored)
    Drop-In: /nix/store/vbz308lam4ny1j73hnbvsjmzp1z3flyv-user-units/hypridle.service.d
             └─overrides.conf
     Active: active (running) since Thu 2024-10-10 10:30:23 IST; 57s ago
 Invocation: 84a63c9a172a416aa213aeda823c7586
       Docs: https://wiki.hyprland.org/Hypr-Ecosystem/hypridle
   Main PID: 2594 (hypridle)
      Tasks: 2 (limit: 17924)
     Memory: 616K (peak: 1.4M)
        CPU: 5ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/hypridle.service
             └─2594 /nix/store/0bxazkddh9vlf708x3grkxvd8pz1x0li-hypridle-0.1.2/bin/hypridle

Oct 10 10:30:23 Ainz-NIX systemd[2088]: Started Hyprland's idle daemon.
```
