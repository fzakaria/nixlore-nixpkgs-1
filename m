From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: Crash on wayland when camera activated
Date: Sat, 05 Jul 2025 03:55:02 +0000
Message-ID: <421983.c3037860536@nixpkgs.nixlore.dev>
In-Reply-To: <421983@nixpkgs.nixlore.dev>
References: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983#issuecomment-3037860536
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my configuration at present: [https://gitee.com/darrishawks/nixfiles/tree/master](url)

I believe I am running xwayland because I have this: 
```
    wayland.windowManager.hyprland = {
      enable = true;
      package = pkgs.hyprland;
      xwayland.enable = true;

      systemd = {
        enable = true;
        variables = ["--all"];
      };
```
