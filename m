From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sun, 22 Jun 2025 16:14:38 +0000
Message-ID: <379994.c2994298386@nixpkgs.nixlore.dev>
In-Reply-To: <379994@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#issuecomment-2994298386
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> I suppose this will need a nixos module as well (for the systemd service).

I already have a home-manager module in my dotfiles. I will submit it to home-manager right after this PR is merged
https://github.com/PerchunPak/nixos-dotfiles/blob/d33ddb3325a6eb725d24d39042d8c8551530e548/modules/home/hyprpanel/default.nix

> Could you give me a TLDR of a beginner config with hyprpanel? I kinda want to replace Waybar.

Sure!

1. Copy-paste [this module](https://github.com/PerchunPak/nixos-dotfiles/blob/d33ddb3325a6eb725d24d39042d8c8551530e548/modules/home/hyprpanel/default.nix) to your config
2. Do `programs.hyprpanel.enable = true`
3. Configure hyprpanel using GUI
4. Translate `.config/hyprpanel/config.json` to nix
  https://github.com/PerchunPak/nixos-dotfiles/blob/d33ddb3325a6eb725d24d39042d8c8551530e548/modules/home/hyprpanel/settings.nix
