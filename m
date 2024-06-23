From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Sun, 23 Jun 2024 14:19:04 +0000
Message-ID: <320737.r2134291317@nixpkgs.nixlore.dev>
In-Reply-To: <320737@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#pullrequestreview-2134291317
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Let's merge this for now, we can remove the option at a later date (after v0.42.0 is released) and maybe possibly improve another existing solution `services.xserver.updateDbusEnvironment`.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
