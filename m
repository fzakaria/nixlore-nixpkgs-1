From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] hyprland: 0.45.2 -> 0.46.2, hyprland-qtutils: init at 0.1.1, hyprgraphics: init at 0.1.1, hyprpaper 0.7.1 -> 0.7.2, xdg-desktop-portal-hyprland: 1.3.6 -> 1.3.9, aquamarine: 0.4.4 -> 0.5.1, hyprlandPlugins: version bumps and update script tweaks
Date: Sun, 29 Dec 2024 12:35:08 +0000
Message-ID: <369101.r2524938587@nixpkgs.nixlore.dev>
In-Reply-To: <369101@nixpkgs.nixlore.dev>
References: <369101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369101#pullrequestreview-2524938587
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland 0.46.0 has [breaking changes](https://github.com/hyprwm/Hyprland/releases/tag/v0.46.0), and Aquamarine 0.5.0 [breaks ABI compatibility](https://github.com/hyprwm/aquamarine/releases/tag/v0.5.0). Are you sure this should be backported?
