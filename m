From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg: fails to lauch portals on niri wm
Date: Wed, 25 Jun 2025 01:09:11 +0000
Message-ID: <391489.c3002285154@nixpkgs.nixlore.dev>
In-Reply-To: <391489@nixpkgs.nixlore.dev>
References: <391489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391489#issuecomment-3002285154
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pneg: I noticed that you're [using ly](https://github.com/pneg/nixos-config/blob/68e8529a72139bc90ed59e5cc74db32f3f5b9f87/configuration.nix#L203) as well. Your config on GitHub looks pretty old (e.g. no niri), but assuming you're still using Ly, could try running `niri-session` in another TTY or using another display manager like GDM or SDDM? Tuigreet also works if you want a TUI greeter.
