From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch starts maximized in Hyprland
Date: Sun, 10 Nov 2024 14:32:09 +0000
Message-ID: <354990.c2466758844@nixpkgs.nixlore.dev>
In-Reply-To: <354990@nixpkgs.nixlore.dev>
References: <354990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354990#issuecomment-2466758844
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to set `services.opensnitch.enable = true;` in configuration.nix, which will launch the program on it's own during startup. There's no need to include it in the hyprland config.

My issue was that I had the service enabled and, apparently, launching opensnitch-ui from the hyprland config causes it to open maximized.
