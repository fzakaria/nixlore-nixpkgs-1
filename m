From: "pixL404" <pixL404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Sat, 04 May 2024 01:16:48 +0000
Message-ID: <308287.c2093939930@nixpkgs.nixlore.dev>
In-Reply-To: <308287@nixpkgs.nixlore.dev>
References: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2093939930
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper workaround for now would be to set `programs.hyprland.envVars.enable = false;`. Those are envvars that should be set only when the _hyprland_ session starts, _not_ categorically set.

Thanks, this worked for me. I can now start X11 sessions again :)
