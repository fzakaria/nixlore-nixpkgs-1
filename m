From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Sun, 14 Apr 2024 07:33:25 +0000
Message-ID: <298896.c2053946608@nixpkgs.nixlore.dev>
In-Reply-To: <298896@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#issuecomment-2053946608
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kitty launches for a second and closes instantly.

Exactly. Before, the window stayed open as intended. When i first run `kitty` and then run `hx` in the kitty window, it stays open as before.

`foot sh hx` shows the same behaviour but without the error output. So i guess the problem is not caused by `kitty`.

> Note: you can disable this by setting the following in your configuration.nix:
> 
> ```nix
> programs.hyprland.systemd.setPath.enable = false;
> ```

Sorry, i didn't think of that. I disabled it and the behaviour is still there. So i guess my problem is unrelated to this PR, sorry.
