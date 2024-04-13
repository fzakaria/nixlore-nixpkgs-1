From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Sat, 13 Apr 2024 16:56:01 +0000
Message-ID: <298896.c2053700921@nixpkgs.nixlore.dev>
In-Reply-To: <298896@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#issuecomment-2053700921
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It worked fine before. Might this be caused by this PR or is this unrelated?

~Working for me. Weird.~
I might have misunderstood the issue.
Please explain what is the expected behaviour.
I don't see any output like that in stdout/err if I run that command.
Kitty launches for a second and closes instantly.

Note: you can disable this by setting the following in your configuration.nix:
```nix
programs.hyprland.systemd.setPath.enable = false;
```
