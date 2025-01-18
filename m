From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-protocols: 0.5.0 -> 0.6.0
Date: Sat, 18 Jan 2025 10:51:49 +0000
Message-ID: <374700.c2599668312@nixpkgs.nixlore.dev>
In-Reply-To: <374700@nixpkgs.nixlore.dev>
References: <374700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374700#issuecomment-2599668312
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as hyprland still builds it's functional. This release added a new protocol which will be used by a future release, along with hypridle and hyprlock to fix a long-standing issue where systemd would suspend the computer before hyprlock was fully initialized, resulting in a brief moment where the desktop would be shown before hyprlock was started when resuming from suspend.
